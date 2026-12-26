package app.nestbox.settings

import android.content.Context
import androidx.annotation.StringRes
import app.nestbox.R
import app.nestbox.host.HostInfo
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.serialization.Serializable
import kotlinx.serialization.json.Json

/** On-screen buttons over the guest display (from Wayondroid). */
@Serializable
enum class NavButtons(@StringRes val labelRes: Int, @StringRes val descriptionRes: Int) {
    Hidden(R.string.nav_hidden_label, R.string.nav_hidden_desc),
    AutoHide(R.string.nav_autohide_label, R.string.nav_autohide_desc),
    Always(R.string.nav_always_label, R.string.nav_always_desc),
}

/** How the guest screen fits the phone screen (from Wayondroid). */
@Serializable
enum class ScreenFit(@StringRes val labelRes: Int, @StringRes val descriptionRes: Int) {
    Fill(R.string.screen_fill_label, R.string.screen_fill_desc),
    KeepAspect(R.string.screen_keep_label, R.string.screen_keep_desc),
}

/**
 * App-wide settings: Wayondroid's settings merged with Nestbox's own.
 * Per-machine options (root, preset, resolution, spoof) stay on each machine.
 */
@Serializable
data class AppSettings(
    /** Language of NestBox's own interface. */
    val language: AppLanguage = AppLanguage.System,
    val defaultPreset: String = "balanced",
    val keepScreenOn: Boolean = true,
    // Hidden: the guest gets the whole screen (VMOS-style). Three-finger tap minimizes.
    val navButtons: NavButtons = NavButtons.Hidden,
    val screenFit: ScreenFit = ScreenFit.Fill,
    val avoidCutout: Boolean = true,
    val guestInternet: Boolean = true,
    /** On by default: software rendering crashes on Snapdragon chips without SVE. */
    val gpuAcceleration: Boolean = true,
    val technicalInfo: Boolean = false,
    /** Copies guest logs and crash reports to /sdcard/Nestbox/logs when a boot fails. */
    val saveBootLogs: Boolean = true,
    /** Android Go settings, smaller app heaps and fewer cached apps in Modern guests. */
    val lowMemory: Boolean = false,
    /** Low memory mode follows the phone's RAM (on below 8 GB) until the user switches it. */
    val lowMemoryAuto: Boolean = true,
    /** Edge-docked floating sidebar with system info, app install and shared files while a machine runs. */
    val hoverSidebar: Boolean = true,
    /** True once the floating sidebar default was applied or the user flipped the switch. */
    val sidebarConfigured: Boolean = false,
)

class SettingsStore(context: Context) {
    private val prefs = context.getSharedPreferences("settings", Context.MODE_PRIVATE)
    private val json = Json { ignoreUnknownKeys = true; encodeDefaults = true }
    /** Phones below 8 GB get low memory mode while it is on auto. */
    val lowRamPhone: Boolean = HostInfo(context).ramGb < 8

    private val _settings = MutableStateFlow(load())
    val settings: StateFlow<AppSettings> = _settings.asStateFlow()

    private fun load(): AppSettings {
        val stored = prefs.getString("app", null)
            ?.let { runCatching { json.decodeFromString(AppSettings.serializer(), it) }.getOrNull() }
        var s = stored ?: AppSettings()
        if (s.lowMemoryAuto) s = s.copy(lowMemory = lowRamPhone)
        if (s.sidebarConfigured) return s
        // The floating sidebar used to be off by default. Turn it on once for existing installs so
        // every phone gets the same sidebar (and the same FPS HUD) instead of the old in-viewport one.
        val n = s.copy(hoverSidebar = true, sidebarConfigured = true)
        prefs.edit().putString("app", json.encodeToString(AppSettings.serializer(), n)).apply()
        return n
    }

    fun update(change: (AppSettings) -> AppSettings) {
        val old = _settings.value
        var n = change(old)
        if (n.hoverSidebar != old.hoverSidebar) n = n.copy(sidebarConfigured = true)
        _settings.value = n
        prefs.edit().putString("app", json.encodeToString(AppSettings.serializer(), n)).apply()
    }
}

/**
 * Xiaomi setup steps the phone cannot report (autostart on some builds, Lock in Recents)
 * plus the process limit, which the pairing flow sets after it verifies the change.
 */
class SetupStore(context: Context) {
    private val prefs = context.getSharedPreferences("setup", Context.MODE_PRIVATE)
    private val _done = MutableStateFlow(read())
    val done: StateFlow<Map<String, Boolean>> = _done.asStateFlow()

    private fun read() = KEYS.associateWith { prefs.getBoolean(it, false) }

    /** Re-reads flags written elsewhere (the pairing service). */
    fun refresh() {
        _done.value = read()
    }

    var finished: Boolean
        get() = prefs.getBoolean("finished", false)
        set(v) = prefs.edit().putBoolean("finished", v).apply()

    fun mark(key: String) = markAll(listOf(key))

    fun markAll(keys: List<String> = KEYS) {
        val e = prefs.edit()
        keys.forEach { e.putBoolean(it, true) }
        e.apply()
        _done.value = _done.value + keys.associateWith { true }
    }

    companion object {
        val KEYS = listOf("autostart", "battery", "recents", "popup", "processes", "gameturbo")
    }
}
