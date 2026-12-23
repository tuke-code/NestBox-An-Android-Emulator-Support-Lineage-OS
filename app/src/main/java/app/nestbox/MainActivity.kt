package app.nestbox

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.SystemBarStyle
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.viewModels
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.platform.LocalContext
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import app.nestbox.service.Notifications
import app.nestbox.settings.AppLocale
import app.nestbox.ui.AppViewModel
import app.nestbox.ui.NestboxRoot
import app.nestbox.ui.theme.NestboxTheme

class MainActivity : ComponentActivity() {
    private val vm: AppViewModel by viewModels()

    /** Applies the chosen app language before the Activity inflates any UI. */
    override fun attachBaseContext(newBase: Context) {
        super.attachBaseContext(AppLocale.wrap(newBase))
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        enableEdgeToEdge(
            statusBarStyle = SystemBarStyle.dark(android.graphics.Color.TRANSPARENT),
            navigationBarStyle = SystemBarStyle.dark(android.graphics.Color.TRANSPARENT),
        )
        super.onCreate(savedInstanceState)
        if (savedInstanceState == null) handle(intent)
        setContent {
            NestboxContent(vm)
        }
    }

    /** Rebuilds the Activity with the new locale when the language setting changes. */
    @Composable
    private fun NestboxContent(vm: AppViewModel) {
        val language = vm.settings.collectAsStateWithLifecycle().value.language
        val activity = LocalContext.current as? Activity
        var applied by remember { mutableStateOf(language) }
        LaunchedEffect(language) {
            if (language != applied) {
                applied = language
                activity?.recreate()
            }
        }
        NestboxTheme { NestboxRoot(vm) }
    }

    override fun onResume() {
        super.onResume()
        (application as? NestboxApp)?.syncHover()
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        handle(intent)
    }

    /** A tap on a machine's notification opens its display. */
    private fun handle(intent: Intent?) {
        intent?.getStringExtra(Notifications.EXTRA_CONSOLE_VM)?.let { vm.consoleVm.value = it }
        intent?.getStringExtra(Notifications.EXTRA_OPEN_VM)?.let { vm.openVm.value = it }
    }
}
