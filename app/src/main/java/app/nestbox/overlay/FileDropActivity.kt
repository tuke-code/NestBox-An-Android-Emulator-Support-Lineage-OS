package app.nestbox.overlay

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.provider.OpenableColumns
import android.widget.Toast
import java.io.File

/**
 * Tiny transparent activity that lets the floating sidebar pick host files and drop them into the
 * running machine's Download folder (ConcordeOS's "O+ Connect File Drop").
 */
class FileDropActivity : Activity() {
    private var vmId: String? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        vmId = intent?.getStringExtra(EXTRA_VM_ID)
        if (savedInstanceState == null) {
            if (vmId == null) { finish(); return }
            val pick = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                addCategory(Intent.CATEGORY_OPENABLE)
                type = "*/*"
                putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true)
            }
            runCatching { startActivityForResult(pick, REQ_PICK) }.onFailure { finish() }
        }
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != REQ_PICK) { finish(); return }
        val id = vmId
        if (resultCode != RESULT_OK || id == null) { finish(); return }
        val uris = ArrayList<Uri>()
        val clip = data?.clipData
        if (clip != null) for (i in 0 until clip.itemCount) clip.getItemAt(i).uri?.let { uris += it }
        data?.data?.let { if (uris.isEmpty()) uris += it }
        if (uris.isEmpty()) { finish(); return }
        Thread {
            val dst = File(filesDir, "vms/$id/guest/rootless/data/media/0/Download")
            var done = 0
            var failed = 0
            dst.mkdirs()
            for (u in uris) {
                runCatching {
                    val name = displayName(u) ?: "dropped-${System.currentTimeMillis()}"
                    val safe = name.substringAfterLast('/').substringAfterLast('\\').replace("..", "_").ifBlank { "dropped.bin" }
                    contentResolver.openInputStream(u).use { input ->
                        requireNotNull(input) { "Cannot open $u" }
                        File(dst, safe).outputStream().use { out -> input.copyTo(out) }
                    }
                    done++
                }.onFailure { failed++ }
            }
            runOnUiThread {
                val msg = when {
                    done > 0 && failed == 0 -> "已投放 $done 个文件到 /sdcard/Download"
                    done > 0 -> "已投放 $done 个文件，$failed 个失败"
                    else -> "文件投放失败"
                }
                Toast.makeText(this, msg, Toast.LENGTH_LONG).show()
                finish()
            }
        }.start()
    }

    private fun displayName(u: Uri): String? = runCatching {
        contentResolver.query(u, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { c ->
            if (c.moveToFirst()) c.getString(0) else null
        }
    }.getOrNull()

    companion object {
        private const val REQ_PICK = 4311
        const val EXTRA_VM_ID = "vmId"
    }
}
