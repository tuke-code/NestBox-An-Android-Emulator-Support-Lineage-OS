package app.nestbox.engine.modern

import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import androidx.core.graphics.drawable.toBitmap
import app.nestbox.bridge.HostApps
import app.nestbox.bridge.Spoof
import app.nestbox.ui.PickActivity
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Job
import kotlinx.coroutines.delay
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch
import java.io.File
import java.io.IOException
import java.util.zip.ZipFile

/**
 * Answers the NestBox app inside a machine (scripts/guest_home): the phone's app list, installing
 * from it, and picking APKs or media on the phone. The guest app's private folder is a folder of
 * NestBox, so both sides talk through files in it that no other app of the phone or guest can read:
 *   request  bridge/req-<n>   "<operation>\n<argument>"
 *   answer   bridge/res-<n>   "ok|error\n<text>"
 * Each appears complete, through a rename.
 */
class GuestBridge(
    private val context: Context,
    private val scope: CoroutineScope,
    private val vmId: String,
    /** The machine's /data. */
    private val data: File,
    private val install: suspend (List<File>) -> Result<String>,
    private val shell: suspend (String, Long) -> String,
    /** Exists until the machine's setup screen is finished. */
    private val setupPending: File,
) {
    private var job: Job? = null

    fun start() {
        job?.cancel()
        job = scope.launch {
            dir()?.listFiles()?.filter { it.name.startsWith("re") }?.forEach { it.delete() }
            if (setupPending.isFile) runCatching { shell(SETUP, 20_000) }
            while (isActive) {
                dir()?.list()?.filter { it.startsWith("req-") && !it.endsWith(".tmp") }?.forEach { name ->
                    val f = File(dir(), name)
                    val (op, arg) = (runCatching { f.readText() }.getOrDefault("") + "\n\n").split("\n", limit = 3)
                    f.delete()
                    launch { answer(name.removePrefix("req-"), runCatching { handle(op, arg) }) }
                }
                delay(700)
            }
        }
    }

    fun stop() {
        job?.cancel()
        job = null
    }

    private fun dir() = File(data, "data/app.nestbox.home/files/bridge").takeIf { it.isDirectory }

    private fun answer(n: String, r: Result<String>) {
        val d = dir() ?: return
        val text = r.fold({ "ok\n$it" }, { "error\n${it.message ?: it.javaClass.simpleName}" })
        publish(File(d, "res-$n")) { it.writeText(text) }
    }

    /** Written beside its place, readable for the guest app's emulated user, then moved there. */
    private fun publish(f: File, write: (File) -> Unit) {
        val tmp = File(f.path + ".tmp")
        write(tmp)
        tmp.setReadable(true, false)
        tmp.renameTo(f)
    }

    private suspend fun handle(op: String, arg: String): String = when (op) {
        "apps" -> apps()
        "install" -> {
            val app = HostApps.list(context).firstOrNull { it.packageName == arg } ?: throw IOException("The phone no longer has this app")
            install(HostApps.files(app)).getOrThrow()
            "Installed"
        }
        "apk" -> pick(PickActivity.APK) { files ->
            val errors = files.mapNotNull { f -> runCatching { installFile(f) }.exceptionOrNull()?.let { "${f.name}: ${it.message}" } }
            if (errors.isNotEmpty()) throw IOException(errors.joinToString("\n"))
            if (files.size == 1) "${files[0].name} installed" else "${files.size} apps installed"
        }
        "set" -> set(arg.substringBefore('='), arg.substringAfter('='))
        "media" -> pick(PickActivity.MEDIA, ::importFiles)
        else -> throw IOException("This version of NestBox does not know \"$op\"")
    }

    /** What the setup screen may change; it never passes a command. */
    private suspend fun set(what: String, value: String): String {
        val cmd = when (what) {
            "setup" -> {
                setupPending.delete()
                return ""
            }
            "night" -> "cmd uimode night " + if (value == "yes") "yes" else "no"
            "font" -> "settings put system font_scale " + (value.toFloatOrNull()?.takeIf { it in 0.8f..1.4f } ?: throw IOException("Unknown size"))
            "name" -> "settings put global device_name " + Spoof.quote(value.filter { it >= ' ' }.take(60))
            else -> throw IOException("Unknown setting")
        }
        val out = shell(cmd, 15_000)
        if (!out.startsWith("exit=0")) throw IOException("The machine refused it")
        return ""
    }

    /** One line per app: package, name, size in bytes. The icons go to bridge/icon-<package>. */
    private fun apps(): String {
        val d = dir() ?: throw IOException("Not ready yet")
        val pm = context.packageManager
        return HostApps.list(context).map { a ->
            val icon = File(d, "icon-${a.packageName}")
            if (!icon.isFile) runCatching {
                val bmp = pm.getApplicationIcon(a).toBitmap(96, 96)
                publish(icon) { f -> f.outputStream().use { bmp.compress(Bitmap.CompressFormat.PNG, 100, it) } }
            }
            val label = pm.getApplicationLabel(a).toString().replace(Regex("\\s+"), " ")
            label to "${a.packageName}\t$label\t${HostApps.files(a).sumOf { it.length() }}"
        }.sortedBy { it.first.lowercase() }.joinToString("\n") { it.second }
    }

    /** Opens the phone's file picker over the machine and hands the chosen files on. */
    private suspend fun pick(kind: String, use: suspend (List<File>) -> String): String {
        val folder = PickActivity.folder(context, vmId)
        folder.deleteRecursively()
        PickActivity.expect(context)
        context.startActivity(
            Intent(context, PickActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                .putExtra(PickActivity.KIND, kind).putExtra(PickActivity.VM, vmId),
        )
        try {
            // PickActivity makes the folder when it has copied everything, empty when cancelled
            repeat(3600) {
                if (folder.isDirectory) {
                    val files = folder.listFiles().orEmpty().filter { it.isFile }.sortedBy { it.name }
                    return if (files.isEmpty()) "" else use(files)
                }
                delay(500)
            }
            return ""
        } finally {
            folder.deleteRecursively()
        }
    }

    /** An APK, or a bundle of split APKs (.apks, .apkm, .xapk). */
    private suspend fun installFile(f: File) {
        if (f.name.endsWith(".apk", ignoreCase = true)) {
            install(listOf(f)).getOrThrow()
            return
        }
        val parts = File(f.path + ".parts").apply { mkdirs() }
        try {
            val apks = try {
                ZipFile(f).use { z ->
                    if (z.getEntry("AndroidManifest.xml") != null) listOf(f)
                    else z.entries().asSequence().filter { it.name.endsWith(".apk") }.mapIndexed { i, e ->
                        File(parts, "$i.apk").also { out -> z.getInputStream(e).use { i2 -> out.outputStream().use { i2.copyTo(it) } } } to e.name
                    }.sortedByDescending { "base" in it.second || "/" !in it.second && "config." !in it.second }.map { it.first }.toList()
                }
            } catch (_: java.util.zip.ZipException) {
                emptyList()
            }
            if (apks.isEmpty()) throw IOException("not an app file")
            install(apks).getOrThrow()
        } finally {
            parts.deleteRecursively()
        }
    }

    private suspend fun importFiles(files: List<File>): String {
        val stage = File(data, "local/tmp/nestbox-files")
        stage.deleteRecursively()
        stage.mkdirs()
        val folders = LinkedHashSet<String>()
        try {
            val moves = files.mapIndexed { i, f ->
                f.copyTo(File(stage, "$i"), overwrite = true)
                val type = android.webkit.MimeTypeMap.getSingleton().getMimeTypeFromExtension(f.extension.lowercase()).orEmpty()
                val folder = when (type.substringBefore('/')) { "image" -> "Pictures"; "video" -> "Movies"; "audio" -> "Music"; else -> "Download" }
                folders += folder
                val to = Spoof.quote("/data/media/0/$folder/${f.name}")
                "mkdir -p /data/media/0/$folder && cp /data/local/tmp/nestbox-files/$i $to && chown media_rw:media_rw $to && chmod 664 $to"
            }
            val out = shell(moves.joinToString(" && "), 600_000)
            if (!out.startsWith("exit=0")) throw IOException(out.lineSequence().drop(1).lastOrNull { it.isNotBlank() } ?: "Could not copy the files")
            runCatching { shell("content call --uri content://media --method scan_volume --arg external_primary", 60_000) }
        } finally {
            stage.deleteRecursively()
        }
        return "${files.size} ${if (files.size == 1) "file" else "files"} in ${folders.joinToString(" and ")}"
    }

    private companion object {
        const val SETUP = "pm grant app.nestbox.home android.permission.CHANGE_CONFIGURATION; " +
            "appops set app.nestbox.home WRITE_SETTINGS allow; am start --user 0 -n app.nestbox.home/.Setup"
    }
}
