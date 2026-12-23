package app.nestbox.overlay

import kotlinx.coroutines.flow.MutableStateFlow

/**
 * Tracks the full-screen guest display that is actually on screen.
 * The floating sidebar and its HUD belong to the guest display only, so they follow this
 * session instead of the VM's running state (which stays true on the console screens too).
 */
object GuestSession {
    /** Machine whose RunScreen is currently composed, or null on the console screens. */
    val activeVmId = MutableStateFlow<String?>(null)
}
