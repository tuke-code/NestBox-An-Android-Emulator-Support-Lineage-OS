package app.nestbox

import android.app.Application
import app.nestbox.engine.ServiceEngine
import app.nestbox.engine.VmEngine
import app.nestbox.host.HostInfo
import app.nestbox.overlay.HoverSidebarService
import app.nestbox.overlay.GuestSession
import app.nestbox.service.Notifications
import app.nestbox.settings.SettingsStore
import app.nestbox.settings.SetupStore
import app.nestbox.vm.VmRepository
import app.nestbox.engine.VmState
import app.nestbox.xiaomi.SetupChecks
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.launch

/**
 * Manual wiring; the app is small enough not to need Hilt.
 * This class also runs in every machine process (":vm1"…), where none of the UI objects are needed.
 */
class NestboxApp : Application() {
    lateinit var host: HostInfo
    lateinit var repo: VmRepository
    lateinit var engine: VmEngine
    lateinit var settings: SettingsStore
    lateinit var setup: SetupStore
    lateinit var checks: SetupChecks

    val isUiProcess: Boolean get() = getProcessName() == packageName
    private val appScope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    private var hoverWatcherStarted = false

    override fun onCreate() {
        super.onCreate()
        if (!isUiProcess) return
        Notifications.ensureChannels(this)
        host = HostInfo(this)
        repo = VmRepository(this)
        settings = SettingsStore(this)
        setup = SetupStore(this)
        checks = SetupChecks(this)
        // Each machine runs in its own VmService process with the container engine.
        engine = ServiceEngine(this) { settings.settings.value }
        appScope.launch { settings.settings.collect { syncHover() } }
        appScope.launch { GuestSession.activeVmId.collect { syncHover() } }
        appScope.launch {
            repo.vms.collect { list ->
                list.forEach { vm ->
                    if (vm.id !in hoverWatched) {
                        hoverWatched += vm.id
                        appScope.launch { engine.state(vm.id).collect { syncHover() } }
                    }
                }
                syncHover()
            }
        }
    }

    private val hoverWatched = mutableSetOf<String>()

    /** Starts/stops the floating sidebar as the setting or a machine's running state changes. */
    fun syncHover() {
        if (!isUiProcess) return
        val enabled = settings.settings.value.hoverSidebar
        // Only while the guest display itself is on screen; the console pages must stay clean.
        val activeId = GuestSession.activeVmId.value
        val active = if (activeId != null && engine.state(activeId).value == VmState.Running) activeId else null
        val name = active?.let { id -> repo.vms.value.firstOrNull { it.id == id }?.name }
        HoverSidebarService.sync(this, enabled, name, active)
    }
}
