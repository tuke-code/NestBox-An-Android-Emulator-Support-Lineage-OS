package app.nestbox.overlay

import android.content.Context
import android.os.SystemClock
import android.system.Os
import android.system.OsConstants
import app.nestbox.service.Heartbeat
import java.io.File

/**
 * Shared state and sampling helpers for the "Trinity FPS HUD". The floating sidebar draws the
 * HUD as a WindowManager overlay; when it is not active the in-viewport sidebar draws the same
 * chip, so both sidebars toggle the same persisted preference.
 */
object FpsHud {
    const val PREF_NAME = "hover_sidebar"
    private const val KEY_ENABLED = "fps_hud"

    /** On by default so every install shows the Trinity HUD; the sidebar toggle persists "off". */
    fun isEnabled(context: Context): Boolean =
        context.getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE).getBoolean(KEY_ENABLED, true)

    fun setEnabled(context: Context, enabled: Boolean) {
        context.getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE).edit().putBoolean(KEY_ENABLED, enabled).apply()
    }

    /** The machine process pid recorded in its heartbeat, or -1 when unknown. */
    fun machinePid(context: Context, vmId: String): Int {
        val hb = Heartbeat.read(context, vmId) ?: return -1
        return if (hb.pid > 0) hb.pid else -1
    }

    /** utime + stime (clock ticks) from /proc/<pid>/stat; -1 when it cannot be read. */
    fun cpuTicks(pid: Int): Long {
        val stat = runCatching { File("/proc/$pid/stat").readText() }.getOrNull() ?: return -1
        val close = stat.lastIndexOf(')')
        if (close < 0) return -1
        val fields = stat.substring(close + 2).split(' ')
        val u = fields.getOrNull(11)?.toLongOrNull() ?: return -1
        val s = fields.getOrNull(12)?.toLongOrNull() ?: return -1
        return u + s
    }

    private val clockTicksPerSecond: Long by lazy {
        runCatching { Os.sysconf(OsConstants._SC_CLK_TCK) }.getOrDefault(100L).takeIf { it > 0 } ?: 100L
    }

    /** Turns successive /proc tick readings into a CPU percentage for one machine process. */
    class CpuSampler {
        private var lastTicks = -1L
        private var lastAt = 0L

        /** -1 until two samples are available. */
        fun sample(pid: Int): Int {
            val ticks = if (pid > 0) cpuTicks(pid) else -1L
            val now = SystemClock.elapsedRealtime()
            val pct = if (ticks >= 0 && lastTicks >= 0 && now > lastAt) {
                ((ticks - lastTicks) * 100.0 / clockTicksPerSecond / ((now - lastAt) / 1000.0)).toInt()
            } else -1
            lastTicks = ticks
            lastAt = now
            return pct
        }
    }
}
