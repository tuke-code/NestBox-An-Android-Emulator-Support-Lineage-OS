package app.nestbox.bridge

import android.content.Context
import android.content.Intent
import android.content.pm.ApplicationInfo
import java.io.File
import java.util.zip.ZipFile

/** The phone's own apps, to install them in a machine, and which CPU types an app was built for. */
object HostApps {
    /** The user's apps with a launcher icon, without NestBox. */
    fun list(context: Context): List<ApplicationInfo> {
        val launcher = Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER)
        return context.packageManager.queryIntentActivities(launcher, 0).map { it.activityInfo.applicationInfo }
            .distinctBy { it.packageName }
            .filter { it.packageName != context.packageName && it.flags and ApplicationInfo.FLAG_SYSTEM == 0 }
    }

    /** The base APK, then its split APKs. */
    fun files(app: ApplicationInfo): List<File> = (listOf(app.sourceDir) + app.splitSourceDirs.orEmpty()).map { File(it) }

    /**
     * Why an app can't run on a system with these CPU types, or null when it can. An app without
     * native code runs on all of them.
     */
    fun cpuMismatch(apks: List<File>, guestAbis: List<String>): String? {
        if (guestAbis.isEmpty()) return null
        val abis = apks.flatMap { f ->
            runCatching {
                ZipFile(f).use { z ->
                    z.entries().asSequence().map { it.name }.filter { it.startsWith("lib/") && it.endsWith(".so") }
                        .map { it.split('/')[1] }.toSet()
                }
            }.getOrDefault(emptySet())
        }.toSet()
        if (abis.isEmpty() || abis.any { it in guestAbis }) return null
        val app = if (abis.any { "64" in it }) "for ${abis.joinToString()} processors" else "32-bit only (${abis.joinToString()})"
        val guest = if (guestAbis.none { "64" !in it }) "64-bit apps only" else "${guestAbis.joinToString()} apps only"
        return "This app is $app. This machine runs $guest."
    }
}
