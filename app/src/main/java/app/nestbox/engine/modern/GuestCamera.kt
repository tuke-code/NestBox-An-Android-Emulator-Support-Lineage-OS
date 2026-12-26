package app.nestbox.engine.modern

import android.Manifest
import android.annotation.SuppressLint
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.graphics.ImageFormat
import android.graphics.Rect
import android.hardware.camera2.CameraCaptureSession
import android.hardware.camera2.CameraCharacteristics
import android.hardware.camera2.CameraDevice
import android.hardware.camera2.CameraManager
import android.hardware.camera2.CaptureRequest
import android.media.Image
import android.media.ImageReader
import android.net.LocalServerSocket
import android.net.LocalSocket
import android.net.LocalSocketAddress
import android.os.Handler
import android.os.HandlerThread
import android.os.SystemClock
import android.util.Size
import app.nestbox.ui.CameraPermissionActivity
import java.io.File
import java.io.OutputStream
import java.nio.ByteBuffer
import java.nio.ByteOrder
import kotlin.concurrent.thread

/**
 * The phone's cameras for a machine. Its camera driver (scripts/guest_camera/camera.cpp, which
 * describes the messages) connects to a socket in the machine's private /data for each camera an
 * app in it opens; the phone's camera runs only while such a connection does.
 */
class GuestCamera(private val context: Context, data: File) {
    private val path = File(data, "local/nestbox-cam")
    private var bound: LocalSocket? = null
    private var server: LocalServerSocket? = null
    private val open = HashSet<Client>()

    fun start() {
        path.parentFile?.mkdirs()
        path.delete()
        val s = LocalSocket()
        s.bind(LocalSocketAddress(path.path, LocalSocketAddress.Namespace.FILESYSTEM))
        bound = s
        val listening = LocalServerSocket(s.fileDescriptor)
        server = listening
        thread(name = "guest-camera", isDaemon = true) {
            while (true) {
                val c = runCatching { listening.accept() }.getOrNull() ?: break
                val client = Client(c)
                synchronized(open) { open += client }
                thread(name = "guest-camera-client", isDaemon = true) {
                    try {
                        client.serve()
                    } catch (e: Exception) {
                        android.util.Log.i(TAG, "camera connection ended: $e")
                    } finally {
                        client.close()
                        synchronized(open) { open -= client }
                    }
                }
            }
        }
    }

    fun stop() {
        // Closing does not wake an accept(); shutting the socket down does
        runCatching { bound?.let { android.system.Os.shutdown(it.fileDescriptor, android.system.OsConstants.SHUT_RDWR) } }
        runCatching { server?.close() }
        runCatching { bound?.close() }
        server = null
        bound = null
        synchronized(open) { open.toList() }.forEach { it.close() }
        path.delete()
    }

    private inner class Client(private val socket: LocalSocket) {
        private val manager = context.getSystemService(CameraManager::class.java)
        private val looper = HandlerThread("guest-camera-phone").apply { start() }
        private val handler = Handler(looper.looper)
        private val lock = Object()

        private var id = ""
        private var asked = false
        private var frameSize = Size(640, 480)
        private var stillSize: Size? = null
        private var fps = 30
        private var flash = 0
        private var zoom = 1000

        private var device: CameraDevice? = null
        private var session: CameraCaptureSession? = null
        private var frames: ImageReader? = null
        private var stills: ImageReader? = null
        private var opening = false
        private var retryAt = 0L
        private var closed = false
        private var photo: ByteArray? = null
        private var photoFailed = false
        private var frameReady = false

        private var buffer = ByteArray(0)
        private var crFirst = true
        private val head = ByteBuffer.allocate(20).order(ByteOrder.LITTLE_ENDIAN)

        fun serve() {
            val input = socket.inputStream.bufferedReader()
            val out = socket.outputStream
            while (true) {
                val a = (input.readLine() ?: return).split(' ')
                when (a[0]) {
                    "open" -> id = a[1]
                    "config" -> {
                        synchronized(lock) {
                            frameSize = Size(a[1].toInt(), a[2].toInt())
                            stillSize = Size(a[3].toInt(), a[4].toInt()).takeIf { it.width > 0 }
                            fps = a[5].toInt()
                        }
                        handler.post(::newSession)
                    }
                    "set" -> {
                        synchronized(lock) {
                            flash = a[1].toInt()
                            zoom = a[2].toInt()
                        }
                        handler.post(::repeat)
                    }
                    "frame" -> sendFrame(out)
                    "still" -> sendStill(out, a[1].toInt(), a[2].toInt())
                }
            }
        }

        private fun answer(out: OutputStream, kind: Int, w: Int = 0, h: Int = 0, cr: Boolean = false, bytes: ByteArray? = null, n: Int = 0) {
            head.clear()
            head.putInt(kind).putInt(w).putInt(h).putInt(if (cr) 1 else 0).putInt(n)
            out.write(head.array())
            if (bytes != null) out.write(bytes, 0, n)
        }

        private fun sendFrame(out: OutputStream) {
            handler.post(::ensureOpen)
            val image = synchronized(lock) {
                val until = SystemClock.elapsedRealtime() + if (session != null) 400 else 30
                while (!frameReady && !closed) {
                    val left = until - SystemClock.elapsedRealtime()
                    if (left <= 0) break
                    lock.wait(left)
                }
                frameReady = false
                runCatching { frames?.acquireLatestImage() }.getOrNull()
            } ?: return answer(out, 0)
            var w = 0
            var h = 0
            try {
                w = image.width and 1.inv()
                h = image.height and 1.inv()
                pack(image, w, h)
            } finally {
                image.close()
            }
            answer(out, 1, w, h, crFirst, buffer, w * h * 3 / 2)
        }

        /** Y, then the colour samples as pairs, without padding. */
        private fun pack(image: Image, w: Int, h: Int) {
            val size = w * h * 3 / 2
            if (buffer.size < size) buffer = ByteArray(size)
            val (y, u, v) = image.planes
            rows(y.buffer, y.rowStride, w, h, 0)
            if (u.pixelStride == 2) {
                order(u.buffer, v.buffer)?.let { crFirst = it }
                val p = if (crFirst) v else u
                rows(p.buffer, p.rowStride, w, h / 2, w * h)
            } else {
                crFirst = false
                var o = w * h
                for (r in 0 until h / 2) for (c in 0 until w / 2) {
                    buffer[o++] = u.buffer.get(r * u.rowStride + c * u.pixelStride)
                    buffer[o++] = v.buffer.get(r * v.rowStride + c * v.pixelStride)
                }
            }
        }

        private fun rows(from: ByteBuffer, stride: Int, w: Int, h: Int, at: Int) {
            if (stride == w) {
                from.position(0)
                // The interleaved plane's last byte belongs to the other one and may be missing
                from.get(buffer, at, minOf(w * h, from.remaining()))
                return
            }
            for (r in 0 until h) {
                from.position(r * stride)
                from.get(buffer, at + r * w, minOf(w, from.remaining()))
            }
        }

        /** The two planes overlap by one byte: true when Cr comes first, null when this picture can't tell. */
        private fun order(u: ByteBuffer, v: ByteBuffer): Boolean? {
            var cb = true
            var cr = true
            val n = minOf(u.limit(), v.limit()) - 2
            for (k in 0 until 200) {
                val i = (n.toLong() * k / 200).toInt() and 1.inv()
                if (u.get(i + 1) != v.get(i)) cb = false
                if (v.get(i + 1) != u.get(i)) cr = false
            }
            return if (cb == cr) null else cr
        }

        private fun sendStill(out: OutputStream, quality: Int, rotation: Int) {
            synchronized(lock) {
                photo = null
                photoFailed = false
            }
            handler.post { takeStill(quality, rotation) }
            val jpeg = synchronized(lock) {
                val until = SystemClock.elapsedRealtime() + 6000
                while (photo == null && !photoFailed && !closed) {
                    val left = until - SystemClock.elapsedRealtime()
                    if (left <= 0) break
                    lock.wait(left)
                }
                photo
            }
            if (jpeg == null) answer(out, 0) else answer(out, 2, bytes = jpeg, n = jpeg.size)
        }

        // Below: on the handler's thread only

        @SuppressLint("MissingPermission")
        private fun ensureOpen() {
            if (closed || device != null || opening || SystemClock.elapsedRealtime() < retryAt) return
            retryAt = SystemClock.elapsedRealtime() + 700
            if (context.checkSelfPermission(Manifest.permission.CAMERA) != PackageManager.PERMISSION_GRANTED) {
                if (!asked) {
                    asked = true
                    CameraPermissionActivity.ask(context)
                }
                return
            }
            opening = true
            try {
                manager.openCamera(id, object : CameraDevice.StateCallback() {
                    override fun onOpened(c: CameraDevice) {
                        opening = false
                        if (closed) return c.close()
                        device = c
                        newSession()
                    }

                    // Another app took it: black until it is free again
                    override fun onDisconnected(c: CameraDevice) = lost(c)
                    override fun onError(c: CameraDevice, error: Int) = lost(c)
                }, handler)
            } catch (e: Exception) {
                android.util.Log.w(TAG, "camera $id: $e")
                opening = false
            }
        }

        private fun lost(c: CameraDevice) {
            opening = false
            c.close()
            if (device == null || device === c) {
                device = null
                dropSession()
            }
        }

        private fun dropSession() {
            synchronized(lock) {
                runCatching { session?.close() }
                session = null
                frames?.close()
                frames = null
                stills?.close()
                stills = null
                frameReady = false
                photoFailed = true
                lock.notifyAll()
            }
        }

        private fun newSession() {
            val c = device ?: return ensureOpen()
            dropSession()
            val f: ImageReader
            val s: ImageReader?
            synchronized(lock) {
                f = ImageReader.newInstance(frameSize.width, frameSize.height, ImageFormat.YUV_420_888, 3)
                s = stillSize?.let { ImageReader.newInstance(it.width, it.height, ImageFormat.JPEG, 2) }
                frames = f
                stills = s
            }
            f.setOnImageAvailableListener({
                synchronized(lock) {
                    frameReady = true
                    lock.notifyAll()
                }
            }, handler)
            s?.setOnImageAvailableListener({ r ->
                runCatching {
                    r.acquireNextImage()?.use { i ->
                        val b = i.planes[0].buffer
                        val bytes = ByteArray(b.remaining()).also { b.get(it) }
                        synchronized(lock) {
                            photo = bytes
                            lock.notifyAll()
                        }
                    }
                }
            }, handler)
            try {
                @Suppress("DEPRECATION")
                c.createCaptureSession(listOfNotNull(f.surface, s?.surface), object : CameraCaptureSession.StateCallback() {
                    override fun onConfigured(cs: CameraCaptureSession) {
                        synchronized(lock) {
                            if (closed || frames !== f) return
                            session = cs
                        }
                        repeat()
                    }

                    override fun onConfigureFailed(cs: CameraCaptureSession) {
                        android.util.Log.w(TAG, "camera $id refused $frameSize and $stillSize")
                    }
                }, handler)
            } catch (e: Exception) {
                android.util.Log.w(TAG, "camera $id: $e")
            }
        }

        private fun request(template: Int): CaptureRequest.Builder? {
            val c = device ?: return null
            val info = manager.getCameraCharacteristics(id)
            return c.createCaptureRequest(template).apply {
                val af = info.get(CameraCharacteristics.CONTROL_AF_AVAILABLE_MODES) ?: intArrayOf()
                if (CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_PICTURE in af) set(CaptureRequest.CONTROL_AF_MODE, CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_PICTURE)
                if (info.get(CameraCharacteristics.FLASH_INFO_AVAILABLE) == true) {
                    set(CaptureRequest.CONTROL_AE_MODE, when (flash) {
                        2 -> CaptureRequest.CONTROL_AE_MODE_ON_AUTO_FLASH
                        3 -> CaptureRequest.CONTROL_AE_MODE_ON_ALWAYS_FLASH
                        else -> CaptureRequest.CONTROL_AE_MODE_ON
                    })
                    set(CaptureRequest.FLASH_MODE, if (flash == 1) CaptureRequest.FLASH_MODE_TORCH else CaptureRequest.FLASH_MODE_OFF)
                }
                info.get(CameraCharacteristics.SENSOR_INFO_ACTIVE_ARRAY_SIZE)?.takeIf { zoom > 1000 }?.let { a ->
                    val w = (a.width() * 1000L / zoom).toInt()
                    val h = (a.height() * 1000L / zoom).toInt()
                    val x = (a.width() - w) / 2
                    val y = (a.height() - h) / 2
                    set(CaptureRequest.SCALER_CROP_REGION, Rect(x, y, x + w, y + h))
                }
            }
        }

        private fun repeat() {
            val s = session ?: return
            val f = frames ?: return
            runCatching {
                s.setRepeatingRequest(request(CameraDevice.TEMPLATE_PREVIEW)!!.apply { addTarget(f.surface) }.build(), null, handler)
            }.onFailure { android.util.Log.w(TAG, "camera $id: $it") }
        }

        private fun takeStill(quality: Int, rotation: Int) {
            val s = session
            val target = stills
            val ok = s != null && target != null && runCatching {
                val r = request(CameraDevice.TEMPLATE_STILL_CAPTURE)!!.apply {
                    addTarget(target.surface)
                    set(CaptureRequest.JPEG_QUALITY, quality.coerceIn(1, 100).toByte())
                    set(CaptureRequest.JPEG_ORIENTATION, rotation)
                }
                s.capture(r.build(), object : CameraCaptureSession.CaptureCallback() {
                    override fun onCaptureFailed(cs: CameraCaptureSession, req: CaptureRequest, failure: android.hardware.camera2.CaptureFailure) = failed()
                }, handler)
            }.onFailure { android.util.Log.w(TAG, "photo: $it") }.isSuccess
            if (!ok) failed()
        }

        private fun failed() = synchronized(lock) {
            photoFailed = true
            lock.notifyAll()
        }

        fun close() {
            synchronized(lock) {
                if (closed) return
                closed = true
                lock.notifyAll()
            }
            runCatching { socket.shutdownInput() }
            runCatching { socket.close() }
            handler.post {
                dropSession()
                device?.close()
                device = null
                looper.quitSafely()
            }
        }
    }

    companion object {
        private const val TAG = "NestboxCamera"

        /**
         * One line for the main back and front camera: id, front, orientation, flash, focal length,
         * sensor size, picture sizes and photo sizes. Needs no permission.
         */
        fun describe(context: Context): String = runCatching {
            val m = context.getSystemService(CameraManager::class.java)
            val lines = ArrayList<String>()
            for (facing in listOf(CameraCharacteristics.LENS_FACING_BACK, CameraCharacteristics.LENS_FACING_FRONT)) {
                val id = m.cameraIdList.firstOrNull { m.getCameraCharacteristics(it).get(CameraCharacteristics.LENS_FACING) == facing } ?: continue
                val c = m.getCameraCharacteristics(id)
                val map = c.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP) ?: continue
                val byArea = compareByDescending<Size> { it.width.toLong() * it.height }
                fun List<Size>.text() = sortedWith(byArea).distinct().joinToString(",") { "${it.width}x${it.height}" }
                // Copied and scaled by the CPU, so nothing above what 30 pictures a second allow
                val frames = map.getOutputSizes(ImageFormat.YUV_420_888).orEmpty().filter {
                    it.width <= 1920 && it.height <= 1440 && it.width % 2 == 0 && it.height % 2 == 0 && it.width >= it.height
                }
                val stills = map.getOutputSizes(ImageFormat.JPEG).orEmpty().filter { it.width >= it.height && it.width.toLong() * it.height <= 16_800_000 }
                if (frames.isEmpty() || stills.isEmpty()) continue
                val size = c.get(CameraCharacteristics.SENSOR_INFO_PHYSICAL_SIZE)
                lines += listOf(
                    id, if (facing == CameraCharacteristics.LENS_FACING_FRONT) 1 else 0, c.get(CameraCharacteristics.SENSOR_ORIENTATION) ?: 90,
                    if (c.get(CameraCharacteristics.FLASH_INFO_AVAILABLE) == true) 1 else 0,
                    c.get(CameraCharacteristics.LENS_INFO_AVAILABLE_FOCAL_LENGTHS)?.firstOrNull() ?: 4f, size?.width ?: 5f, size?.height ?: 4f,
                    frames.text(), stills.text(),
                ).joinToString(" ")
            }
            lines.joinToString("\n", postfix = "\n")
        }.getOrDefault("")
    }
}
