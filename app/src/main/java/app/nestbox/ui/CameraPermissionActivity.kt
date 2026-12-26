package app.nestbox.ui

import android.Manifest
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.widget.Toast
import app.nestbox.R
import app.nestbox.settings.appString
import androidx.activity.ComponentActivity
import androidx.activity.result.contract.ActivityResultContracts

/** Asks for the phone's camera when an app inside a machine opens it (engine/modern/GuestCamera). */
class CameraPermissionActivity : ComponentActivity() {
    private val request = registerForActivityResult(ActivityResultContracts.RequestPermission()) { granted ->
        if (!granted) Toast.makeText(this, appString(R.string.toast_camera_permission), Toast.LENGTH_LONG).show()
        finish()
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        if (savedInstanceState == null) request.launch(Manifest.permission.CAMERA)
    }

    companion object {
        fun ask(context: Context) {
            PickActivity.expect(context)
            context.startActivity(Intent(context, CameraPermissionActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        }
    }
}
