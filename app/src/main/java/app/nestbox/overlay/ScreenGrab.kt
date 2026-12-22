package app.nestbox.overlay

import android.graphics.Bitmap
import android.graphics.PixelFormat
import android.os.Handler
import android.os.Looper
import android.view.PixelCopy
import android.view.SurfaceView
import java.lang.ref.WeakReference

/**
 * The full-screen RunScreen owns the SurfaceView that shows the guest. The floating sidebar
 * (a service in the same process) borrows that view to take a PixelCopy screenshot, exactly like
 * the in-viewport sidebar does.
 */
object ScreenGrab {
    @Volatile private var ref: WeakReference<SurfaceView>? = null

    fun attach(view: SurfaceView?) {
        ref = if (view == null) null else WeakReference(view)
    }

    fun detach(view: SurfaceView?) {
        if (ref?.get() === view) ref = null
    }

    /** Returns the current view if it is attached, laid out and its surface is alive. */
    fun liveView(): SurfaceView? {
        val v = ref?.get() ?: return null
        return if (v.width > 0 && v.height > 0 && v.holder.surface.isValid) v else null
    }

    fun capture(view: SurfaceView, done: (Bitmap?) -> Unit) {
        val w = view.width
        val h = view.height
        if (w <= 0 || h <= 0) { done(null); return }
        val bmp = runCatching { Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888) }.getOrNull() ?: return done(null)
        runCatching {
            PixelCopy.request(view, bmp, { r -> done(if (r == PixelCopy.SUCCESS) bmp else null) }, Handler(Looper.getMainLooper()))
        }.onFailure { done(null) }
    }
}
