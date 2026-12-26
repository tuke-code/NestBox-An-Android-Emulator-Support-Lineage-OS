package app.nestbox.ui

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.provider.OpenableColumns
import android.widget.Toast
import app.nestbox.R
import app.nestbox.settings.appString
import androidx.activity.ComponentActivity
import androidx.activity.result.contract.ActivityResultContracts
import androidx.lifecycle.lifecycleScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File

/**
 * The phone's file picker, opened from inside a machine (engine/modern/GuestBridge). Copies what
 * was chosen into [folder], which appears once it is complete; empty means cancelled.
 */
class PickActivity : ComponentActivity() {
    private val picker = registerForActivityResult(ActivityResultContracts.OpenMultipleDocuments()) { uris -> take(uris) }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        if (savedInstanceState != null) return
        val types = if (intent.getStringExtra(KIND) == APK) {
            // Bundles (.apks, .xapk) have no type of their own
            arrayOf("application/vnd.android.package-archive", "application/octet-stream", "application/zip")
        } else arrayOf("*/*")
        runCatching { picker.launch(types) }.onFailure { take(emptyList()) }
    }

    private fun take(uris: List<Uri>) {
        val out = folder(this, intent.getStringExtra(VM).orEmpty())
        val part = File(out.path + ".part")
        if (uris.isNotEmpty()) Toast.makeText(this, appString(R.string.toast_copying_to_machine), Toast.LENGTH_SHORT).show()
        lifecycleScope.launch {
            withContext(Dispatchers.IO) {
                part.deleteRecursively()
                part.mkdirs()
                for ((i, uri) in uris.withIndex()) runCatching {
                    val name = contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)
                        ?.use { if (it.moveToFirst()) it.getString(0) else null } ?: "file-$i"
                    var to = File(part, name.replace(Regex("[/\\x00-\\x1f]"), "_").trimStart('.').ifBlank { "file-$i" })
                    if (to.exists()) to = File(part, "$i-${to.name}")
                    contentResolver.openInputStream(uri)!!.use { input -> to.outputStream().use { input.copyTo(it) } }
                }
                part.renameTo(out)
            }
            finish()
        }
    }

    companion object {
        const val KIND = "kind"
        const val VM = "vm"
        const val APK = "apk"
        const val MEDIA = "media"

        fun folder(context: Context, vmId: String) = File(context.cacheDir, "pick-$vmId")

        private fun mark(context: Context) = File(context.cacheDir, "picking")

        /** Called from the machine's process just before this opens, so the run screen stays (it minimizes when left). */
        fun expect(context: Context) = mark(context).writeText("")
        fun isExpected(context: Context) = System.currentTimeMillis() - mark(context).lastModified() < 4000
    }
}
