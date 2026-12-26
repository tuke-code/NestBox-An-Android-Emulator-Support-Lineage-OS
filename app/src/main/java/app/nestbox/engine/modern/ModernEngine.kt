package app.nestbox.engine.modern

import android.content.Context
import android.view.KeyEvent
import android.view.MotionEvent
import android.view.Surface
import app.nestbox.bridge.HostApps
import app.nestbox.bridge.Spoof
import app.nestbox.bridge.hw.HwBridgeServer
import app.nestbox.engine.BootLogs
import app.nestbox.engine.ProcUtil
import app.nestbox.engine.VmEngine
import app.nestbox.engine.VmState
import app.nestbox.engine.rom.RomStore
import app.nestbox.host.HostInfo
import app.nestbox.settings.AppSettings
import app.nestbox.vm.Catalog
import app.nestbox.vm.HardwareProfile
import app.nestbox.vm.Health
import app.nestbox.vm.SpoofProfile
import app.nestbox.vm.VmConfig
import com.hexadecinull.vineos.`native`.VineRuntime
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.delay
import kotlinx.coroutines.ensureActive
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.flow
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import kotlinx.serialization.json.Json
import kotlinx.serialization.json.jsonObject
import kotlinx.serialization.json.jsonPrimitive
import java.io.File
import java.io.IOException
import java.security.MessageDigest
import java.util.Locale
import java.util.zip.ZipFile

/**
 * Modern mode: Wayondroid's rootless engine (tawcroot + binderd + gfxstream) booting a Waydroid
 * LineageOS 20 image. Runs inside the machine's VmService process; the helper is its child.
 */
class ModernEngine(
    private val context: Context,
    private val settings: AppSettings,
) : VmEngine {
    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private val host = HostInfo(context)
    private val roms = RomStore(context)
    private val base = File(context.filesDir, "vms")
    private val state = MutableStateFlow<VmState>(VmState.Stopped)
    private val log = ArrayList<String>()
    private var vm: VmConfig? = null
    private var helper: HelperLink? = null
    private var display = 0L
    private var surface: Surface? = null
    private var viewW = 0
    private var viewH = 0
    private var watchdog: Job? = null
    /** Whether this boot asked the engine for GPU acceleration (see gpuFallback). */
    private var usedGpu = false
    private val gpuPrefs by lazy { context.getSharedPreferences("engine", Context.MODE_PRIVATE) }
    private var hwBridge: HwBridgeServer? = null
    private var batteryJob: Job? = null
    private var wifiSyncJob: Job? = null
    private var vibrateJob: Job? = null
    /** When the running machine was started (measurement builds report its run time). */
    private var startedAt = 0L

    private fun guestDir(id: String) = File(base, "$id/guest")

    /** Removes the previous run's engine sockets (see start). */
    private fun clearStaleSockets(id: String) {
        val run = File(guestDir(id), "rootless/run")
        for (name in listOf("kumquat-gpu-0", "vine-gralloc", "wayland-0", "gl",
                            "pulse/native", "vos/vos")) {
            runCatching { File(run, name).delete() }
        }
    }

    private fun line(text: String, pct: Float) {
        synchronized(log) {
            log += text
            while (log.size > 200) log.removeAt(0)
        }
        state.value = VmState.Booting(pct, text, synchronized(log) { log.toList() })
    }

    override suspend fun prepare(vm: VmConfig, onProgress: (Float, String) -> Unit) = withContext(Dispatchers.IO) {
        val dir = guestDir(vm.id)
        // Unpacked for good: the images are gone (dropImages)
        if (File(dir, UNPACKED).isFile) {
            // Never unpack over it: that starts with erasing the machine's data
            if (!File(dir, "rootless/rootfs/system/bin/init").exists()) throw IOException("This machine's system files are damaged")
            return@withContext
        }
        if (File(dir, "system.img").isFile) return@withContext
        val rom = Catalog.rom(vm.romId)
        if (rom.source is Catalog.Source.Waydroid) {
            val (system, vendor) = roms.ensureWaydroid(rom) { p, t -> onProgress(p * 0.7f, t) }
            unpackWaydroid(rom, system, vendor, dir) { p, t -> onProgress(0.7f + p * 0.3f, t) }
            return@withContext
        }
        val vrom = roms.ensure(rom, vm.id, vm.importUri) { p, t -> onProgress(p * 0.7f, t) }
        unpackVrom(vrom, dir) { p, t -> onProgress(0.7f + p * 0.3f, t) }
        roms.delete(rom, vm.id) // imported copies are not kept twice
    }

    /** Waydroid's release zips: the .img inside each becomes system.img / vendor.img. */
    private fun unpackWaydroid(rom: Catalog.Rom, system: File, vendor: File, dir: File, progress: (Float, String) -> Unit) {
        dir.mkdirs()
        ZipFile(system).use { sz ->
            ZipFile(vendor).use { vz ->
                val wanted = listOf("system.img" to sz, "vendor.img" to vz).map { (name, zip) ->
                    val e = zip.entries().asSequence().firstOrNull { !it.isDirectory && it.name.endsWith(".img") }
                        ?: throw IOException("${if (zip === sz) system.name else vendor.name} has no image inside")
                    Triple(name, zip, e)
                }
                val need = wanted.sumOf { it.third.size }
                checkSpace(dir, need)
                var done = 0L
                for ((name, zip, entry) in wanted) {
                    extractEntry(zip, entry, File(dir, name), null) { n ->
                        done += n
                        progress(done.toFloat() / need, "Unpacking $name · ${RomStore.mb(done)} / ${RomStore.mb(need)}")
                    }
                }
            }
        }
        File(dir, "manifest.json").writeText(
            """{"kind":"waydroid","name":"${rom.name}","androidVersion":"${GuestProps.release(rom.sdk)}","apiLevel":${rom.sdk}}""" + "\n"
        )
    }

    private fun checkSpace(dir: File, need: Long) {
        val free = dir.usableSpace
        if (free < need + 1_000_000_000L) {
            throw IOException("Not enough free storage: needs ${RomStore.mb(need + 1_000_000_000L)}, ${RomStore.mb(free)} free")
        }
    }

    /** Copies one zip entry to [out] (through a .part file), checking its SHA-256 when [expected] is given. */
    private fun extractEntry(zip: ZipFile, entry: java.util.zip.ZipEntry, out: File, expected: String?, onBytes: (Long) -> Unit) {
        val part = File(out.path + ".part")
        val md = MessageDigest.getInstance("SHA-256")
        var pending = 0L
        zip.getInputStream(entry).use { input ->
            part.outputStream().buffered(1 shl 18).use { os ->
                val buf = ByteArray(1 shl 18)
                while (true) {
                    val n = input.read(buf)
                    if (n < 0) break
                    md.update(buf, 0, n)
                    os.write(buf, 0, n)
                    pending += n
                    if (pending > 20_000_000) {
                        onBytes(pending)
                        pending = 0
                    }
                }
            }
        }
        if (pending > 0) onBytes(pending)
        val sha = md.digest().joinToString("") { "%02x".format(it) }
        if (expected != null && !sha.equals(expected, true)) {
            part.delete()
            throw IOException("${out.name} is damaged (checksum mismatch). Delete the machine and download again.")
        }
        if (!part.renameTo(out)) throw IOException("Could not save ${out.name}")
    }

    /** .vrom = zip with manifest.json (sha256 per image), system.img and optional vendor.img. */
    private fun unpackVrom(vrom: File, dir: File, progress: (Float, String) -> Unit) {
        dir.mkdirs()
        ZipFile(vrom).use { zip ->
            val manifestText = zip.getEntry("manifest.json")?.let { e -> zip.getInputStream(e).bufferedReader().use { it.readText() } }
                ?: throw IOException("This ROM file has no manifest.json")
            val sums = runCatching {
                Json.parseToJsonElement(manifestText).jsonObject["sha256"]?.jsonObject
                    ?.mapValues { it.value.jsonPrimitive.content }
            }.getOrNull().orEmpty()
            val wanted = listOf("vendor.img", "system.img").mapNotNull { n -> zip.getEntry(n)?.let { n to it } }
            if (wanted.none { it.first == "system.img" }) throw IOException("This ROM file has no system.img")
            val need = wanted.sumOf { it.second.size }
            checkSpace(dir, need)
            File(dir, "manifest.json").writeText(manifestText)
            var done = 0L
            for ((name, entry) in wanted) {
                extractEntry(zip, entry, File(dir, name), sums[name]) { n ->
                    done += n
                    progress(done.toFloat() / need, "Unpacking $name · ${RomStore.mb(done)} / ${RomStore.mb(need)}")
                }
            }
        }
    }

    override suspend fun start(vm: VmConfig, surface: Surface?) {
        this.vm = vm
        if (surface != null) this.surface = surface
        synchronized(log) { log.clear() }
        // An engine that crashed (the GPU server's SIGSEGV, a killed process) leaves its
        // unix sockets behind, and the next start failed with "Address already in use"
        // until they were removed. The engine recreates them.
        clearStaleSockets(vm.id)
        line("[nestbox] NestBox engine · Android ${GuestProps.release(Catalog.rom(vm.romId).sdk)} · ${vm.name}", 0f)
        try {
            prepare(vm) { p, t -> line(t, p * 0.4f) }
            line("[nestbox] starting rootless engine", 0.42f)
            val link = HelperLink(scope, listOf(nativeLib("libvine_helper.so"), "--rootless", "--base", base.path))
            helper = link
            // Events from an engine that was replaced (GPU fallback) must not touch the new boot.
            scope.launch { link.events.collect { e -> if (helper === link) onEvent(e) } }
            link.connect()
            val p = Catalog.preset(vm.preset).let { pr ->
                // A preset never asks for more than the phone has.
                val dm = context.getSystemService(android.hardware.display.DisplayManager::class.java)
                val maxHz = dm?.getDisplay(android.view.Display.DEFAULT_DISPLAY)?.supportedModes
                    ?.maxOfOrNull { it.refreshRate.toInt() } ?: 60
                pr.copy(
                    cores = pr.cores.coerceAtMost(Runtime.getRuntime().availableProcessors()),
                    ramGb = pr.ramGb.coerceAtMost((host.ramGb / 2).coerceAtLeast(2)),
                    fps = pr.fps.coerceAtMost(maxHz.coerceAtLeast(60)),
                )
            }
            val (w, h) = vm.res.split('×', 'x').map { it.trim().toInt() }.let { it[0] to it[1] }
            val dm = context.resources.displayMetrics
            val dpi = (dm.densityDpi * w / dm.widthPixels.coerceAtLeast(1)).coerceIn(160, 640)
            line("[nestbox] boot ${w}x$h @ ${p.fps} · ${if (settings.gpuAcceleration) "GPU (gfxstream)" else "software rendering"}", 0.45f)
            // The rootfs only exists after the first boot extracts it, so this applies from the second boot.
            // NestBox's engine build applies these on every start, from the first boot.
            val rom = Catalog.rom(vm.romId)
            if (app.nestbox.BuildConfig.TAWC_STATS) {
                // Every run is measured on its own: tawcroot adds into this file from every guest process.
                File(guestDir(vm.id), "rootless/tawcroot-stats").delete()
                line("[nestbox] measurement build: trap statistics on, saved at Power off", 0.45f)
            }
            startedAt = android.os.SystemClock.elapsedRealtime()
            forgetAppIds(vm)
            hwBridge?.stop()
            wifiSyncJob?.cancel()
            val tawcrootDir = File(guestDir(vm.id), "rootless/tawcroot")
            hwBridge = HwBridgeServer(
                context = context,
                host = host,
                scope = scope,
                initialVm = vm,
                tawcrootDir = tawcrootDir,
                onHostWifiChanged = {
                    val curVm = this@ModernEngine.vm
                    if (curVm != null && state.value is VmState.Running) {
                        wifiSyncJob?.cancel()
                        wifiSyncJob = scope.launch { applyNetworkTransport(curVm, explicitSwitch = false) }
                    }
                },
            ).also { it.start() }
            GuestProps.writeOverlay(guestDir(vm.id), rom, settings.lowMemory, vm, context.applicationInfo.nativeLibraryDir, context.assets, GuestCamera.describe(context))
            // The pulse server reads this when a record stream opens (host | simulated | off).
            runCatching { File(guestDir(vm.id), "rootless/run/pulse/mic.mode").apply { parentFile?.mkdirs() }.writeText(vm.hardware.micMode) }
            if (vm.root) line("[nestbox] root on (su)", 0.46f)
            if (vm.shared) line("[nestbox] shared folder: /sdcard/Nestbox ↔ /sdcard/Host", 0.46f)
            if (settings.lowMemory) line("[nestbox] low memory mode on", 0.46f)
            val gpuFailed = gpuPrefs.getInt(GPU_FAILED + vm.romId, 0) == versionCode()
            val gpu = settings.gpuAcceleration && rom.sdk >= 33 && !gpuFailed
            if (settings.gpuAcceleration && rom.sdk < 33) line("[nestbox] Android ${GuestProps.release(rom.sdk)} has no ANGLE: software rendering", 0.46f)
            else if (settings.gpuAcceleration && gpuFailed) line("[nestbox] this phone's GPU driver failed with this Android before: software rendering", 0.46f)
            usedGpu = gpu
            suspend fun attemptStart(): HelperReply = link.request(
                "start", vm.id, guestDir(vm.id).path,
                "ram_mb=${p.ramGb * 1024}",
                "cpu_cores=${p.cores}",
                "data_size_mb=16384",
                "width=$w", "height=$h", "dpi=$dpi",
                "refresh=${p.fps}",
                "network=${if (settings.guestInternet) "nat" else "none"}",
                "graphics=${if (gpu) "gfxstream" else "cpu"}",
                "qemu32=0",
                timeoutMs = 180_000,
            )
            var reply = attemptStart()
            if (!reply.ok && reply.payload.contains("Address already in use")) {
                // A crashed engine may still be releasing its sockets; clean again and retry once.
                delay(1500)
                clearStaleSockets(vm.id)
                reply = attemptStart()
            }
            if (!reply.ok) return fail(reply.payload.ifBlank { "The machine could not be started" })
            openDisplay()
            watchdog = scope.launch { watchBoot(vm) }
        } catch (e: Exception) {
            fail(e.message ?: e.javaClass.simpleName)
        }
    }

    private fun onEvent(e: HelperEvent) {
        when (e.name) {
            "state" -> {
                if (e.fields.getOrNull(0) != vm?.id) return
                when (e.fields.getOrNull(1)) {
                    "running" -> {
                        watchdog?.cancel()
                        openDisplay()
                        if (state.value !is VmState.Booting || homeJob?.isActive == true) return
                        homeJob = scope.launch {
                            waitForHome()
                            if (!isActive || state.value !is VmState.Booting) return@launch
                            state.value = VmState.Running
                            startBridge()
                            startBatterySync()
                            // Best effort: the machine may stop meanwhile, which must not take this process along
                            runCatching { tuneRunningGuest() }
                            runCatching { dropImages() }
                        }
                    }
                    "error" -> scope.launch {
                        val msg = e.fields.getOrNull(2).orEmpty().ifBlank { "The machine stopped unexpectedly" }
                        if (msg.startsWith("The GPU server exited") && usedGpu && state.value is VmState.Booting) gpuFallback(msg)
                        else fail(msg)
                    }
                    "stopped" -> if (state.value !is VmState.Failed) state.value = VmState.Stopped
                }
            }
            "helper_exit" -> if (state.value is VmState.Booting || state.value is VmState.Running) {
                val why = e.fields.firstOrNull().orEmpty()
                scope.launch { fail(why) }
            }
        }
    }

    private var homeJob: Job? = null
    private var compileJob: Job? = null

    /**
     * Android reports "booted" some seconds before its home screen is there to be touched. The
     * splash stays until a window has the focus, 20 seconds at most.
     */
    private suspend fun waitForHome() {
        line("[nestbox] waiting for the home screen", 0.97f)
        val until = android.os.SystemClock.elapsedRealtime() + 20_000
        while (android.os.SystemClock.elapsedRealtime() < until) {
            val focus = runCatching { sh("dumpsys window | grep mCurrentFocus", 5_000) }.getOrDefault("")
            if ("mCurrentFocus=Window{" in focus && "FallbackHome" !in focus) return
            delay(400)
        }
    }

    private var bridge: GuestBridge? = null
    private var camera: GuestCamera? = null

    private fun startBridge() {
        val id = vm?.id ?: return
        bridge?.stop()
        bridge = GuestBridge(context, scope, id, File(guestDir(id), "rootless/data"), { installApk(id, it) }, ::sh, File(guestDir(id), GuestProps.SETUP_PENDING)).also { it.start() }
        camera?.stop()
        camera = null
        if (Catalog.rom(vm!!.romId).sdk < 33) return // the driver's interface is Android 13's
        camera = GuestCamera(context, File(guestDir(id), "rootless/data")).also { c ->
            runCatching { c.start() }.onFailure { line("[nestbox] no camera: ${it.message}", 1f) }
        }
    }

    /**
     * A new Android ID was chosen: without this file Android gives every app a new one of its own
     * at the next start (apps never see the system's). The system's follows in tuneRunningGuest.
     */
    private fun forgetAppIds(vm: VmConfig) {
        val id = vm.spoof.androidId ?: return
        if (runCatching { File(guestDir(vm.id), ID_APPLIED).readText() }.getOrNull() == id) return
        val users = File(guestDir(vm.id), "rootless/data/system/users/0")
        for (n in listOf("settings_ssaid.xml", "settings_ssaid.xml.fallback")) File(users, n).delete()
    }

    /**
     * The system booted from its unpacked files, so the images they came from (about 2 GB) can go.
     * The marker first: without it and without images the helper would not start the machine.
     */
    private fun dropImages() {
        val dir = guestDir(vm?.id ?: return)
        if (!File(dir, "rootless/rootfs/system/bin/init").exists()) return
        File(dir, UNPACKED).writeText("1")
        File(dir, "system.img").delete()
        File(dir, "vendor.img").delete()
    }

    /** Settings Android reads at runtime: keep fewer apps cached so the guest stays small. */
    private suspend fun tuneRunningGuest() {
        val h = helper ?: return
        val id = vm?.id ?: return
        val rom = vm?.let { Catalog.rom(it.romId) }
        val cmds = (if (settings.lowMemory) GuestProps.RUNTIME_COMMANDS else GuestProps.RUNTIME_COMMANDS_FULL) + rom?.afterBoot.orEmpty()
        // Google services off: Play Services, its framework and the Play Store are disabled, not removed.
        val verb = if (vm?.gms != false) "enable" else "disable-user --user 0"
        // device_config and pm keep their settings across boots, and each pm starts a Java
        // process: run them only when something changed, not into every boot's first seconds.
        val applied = File(guestDir(id), "nestbox.applied")
        val key = (cmds.map { it.joinToString(" ") } + "gms=$verb").joinToString("\n")
        if (runCatching { applied.readText() }.getOrNull() != key) {
            var ok = true
            for (cmd in cmds) {
                ok = runCatching { h.request("exec", id, "8000", *cmd.toTypedArray(), timeoutMs = 10_000).ok }.getOrDefault(false) && ok
            }
            // A ROM without Google has none of these packages: pm fails, nothing to change.
            ok = runCatching { sh(GMS_PACKAGES.joinToString("; ") { "pm $verb $it >/dev/null 2>&1" }, 30_000) }.isSuccess && ok
            if (ok) applied.writeText(key)
        }
        val tuned = File(guestDir(id), "nestbox.tuned")
        if (runCatching { tuned.readText() }.getOrNull() != GuestProps.TUNED_VERSION) {
            val shell = if (tuned.isFile) GuestProps.TUNE_SHELL else GuestProps.FIRST_BOOT_SHELL
            if (exitOk(runCatching { sh(shell, 60_000) }.getOrDefault(""))) tuned.writeText(GuestProps.TUNED_VERSION)
        }
        val compiled = File(guestDir(id), "nestbox.compiled")
        if (!compiled.isFile) compileJob = scope.launch {
            delay(120_000)
            if (exitOk(runCatching { sh(GuestProps.COMPILE, 30 * 60_000) }.getOrDefault(""))) compiled.writeText("1")
        }
        val newId = vm?.spoof?.androidId
        val idApplied = File(guestDir(id), ID_APPLIED)
        if (newId != null && runCatching { idApplied.readText() }.getOrNull() != newId &&
            exitOk(runCatching { sh("settings put secure android_id ${Spoof.quote(newId)}", 10_000) }.getOrDefault(""))
        ) idApplied.writeText(newId)
        vm?.spoof?.let { p ->
            if (p.region != "Off" || p.simulateSim) runCatching { sh(Spoof.liveCommands(p).joinToString("; "), 20_000) }
            else runCatching { sh(Spoof.timeZoneCommands(p).joinToString("; "), 20_000) }
            startLocation(p)
        }
        vm?.let { applyNetworkTransport(it) }
        startBatterySync()
        vm?.let { applyHardwareRuntime(it.hardware) }
        startVibrateSync()
    }

    /**
     * Host vibration: watches the guest's vibrator manager for a new vibration and replays its
     * duration on the phone. Only runs while the vibration mapping is "host".
     */
    private fun startVibrateSync() {
        vibrateJob?.cancel()
        vibrateJob = scope.launch {
            var lastStart = ""
            var primed = false
            while (isActive && state.value is VmState.Running) {
                val mode = vm?.hardware?.vibrateMode ?: "host"
                if (mode == "host") {
                    val out = shSafe(
                        "dumpsys vibrator_manager 2>/dev/null | awk '/mCurrentVibration:/{f=1} f&&/createTime:/{print; exit}'",
                        6_000,
                    ).orEmpty()
                    val start = Regex("startTime: ([^,]+)").find(out)?.groupValues?.get(1)?.trim().orEmpty()
                    if (start.isNotEmpty() && start != lastStart && primed) {
                        lastStart = start
                        val duration = Regex("durationMs: (\\d+)").find(out)?.groupValues?.get(1)?.toLongOrNull() ?: 0L
                        if (duration > 0) vibrateHost(duration)
                    } else if (start.isNotEmpty()) {
                        // Remember the last vibration from before the mapping switched to host; do not replay it.
                        lastStart = start
                    }
                    primed = true
                } else {
                    lastStart = ""
                    primed = false
                }
                delay(500)
            }
        }
    }

    private fun vibrateHost(durationMs: Long) {
        runCatching {
            val vibrator = if (android.os.Build.VERSION.SDK_INT >= 31) {
                context.getSystemService(android.os.VibratorManager::class.java)?.defaultVibrator
            } else {
                @Suppress("DEPRECATION")
                context.getSystemService(android.os.Vibrator::class.java)
            }
            vibrator?.vibrate(android.os.VibrationEffect.createOneShot(durationMs.coerceIn(1, 5_000), android.os.VibrationEffect.DEFAULT_AMPLITUDE))
        }
    }

    /** Mirrors the host battery's level, temperature and charging flags into the guest. */
    private fun startBatterySync() {
        batteryJob?.cancel()
        batteryJob = scope.launch {
            var prev: HostInfo.BatterySnapshot? = null
            while (isActive && state.value is VmState.Running) {
                val mode = vm?.hardware?.batteryMode ?: "host"
                if (mode == "off") {
                    runCatching { sh("cmd battery reset", 10_000) }
                    prev = null
                } else {
                    val b = if (mode == "simulated") {
                        // Virtual battery is edited per machine on the device mapping page.
                        val hw = vm?.hardware
                        val level = (hw?.batteryLevel ?: 75).coerceIn(1, 100)
                        val charging = hw?.batteryCharging == true
                        HostInfo.BatterySnapshot(
                            level = level, tempDeciC = 320,
                            ac = charging, usb = false, wireless = false,
                            status = if (charging) 2 else 3,
                        )
                    } else host.battery()
                    if (b != null && b != prev) {
                        val cmd = listOf(
                            "cmd battery set present 1",
                            "cmd battery set level ${b.level}",
                            "cmd battery set temp ${b.tempDeciC}",
                            "cmd battery set ac ${if (b.ac) 1 else 0}",
                            "cmd battery set usb ${if (b.usb) 1 else 0}",
                            "cmd battery set wireless ${if (b.wireless) 1 else 0}",
                            "cmd battery set status ${b.status}",
                        ).joinToString(" && ")
                        if (runCatching { sh(cmd, 10_000) }.isSuccess) prev = b
                    }
                }
                delay(15_000)
            }
        }
    }

    /** Applies the guest-side parts of a hardware profile: vibration, microphone privacy, Bluetooth. */
    private suspend fun applyHardwareRuntime(hw: HardwareProfile) {
        runCatching {
            sh("settings put system vibrate_on ${if (hw.vibrateMode == "off") 0 else 1}", 8_000)
        }
        // Microphone mapping: the pulse server reads run/pulse/mic.mode for every record stream
        // ("host" captures the phone, "simulated" delivers silence, "off" refuses recording).
        writeMicMode(hw.micMode)
        runCatching {
            val btCmd = if (hw.bluetoothMode == "off") "cmd bluetooth_manager disable" else "cmd bluetooth_manager enable"
            sh(btCmd, 8_000)
        }
    }

    /** Writes the microphone mode next to the pulse socket in the helper's work directory. */
    private fun writeMicMode(mode: String) {
        val id = vm?.id ?: return
        runCatching {
            val dir = File(guestDir(id), "rootless/run/pulse")
            if (dir.isDirectory) File(dir, "mic.mode").writeText(mode)
        }
    }

    /** Switches the guest network transport between Ethernet (eth0), Wi-Fi (wlan0) and mobile data. */
    private suspend fun applyNetworkTransport(v: VmConfig, explicitSwitch: Boolean = true) {
        if (!settings.guestInternet) {
            runCatching { sh("service call ethernet 13 i32 0; cmd wifi set-wifi-enabled disabled; cmd phone data disable", 10_000) }
            return
        }
        val hw = v.hardware
        if (hw.ethernetEnabled) {
            if (explicitSwitch) {
                runCatching { sh("cmd wifi set-verbose-logging disabled; service call ethernet 13 i32 1; cmd wifi set-wifi-enabled disabled; cmd phone data enable", 15_000) }
            }
            return
        }
        if (hw.wifiMode == "off") {
            if (explicitSwitch) {
                runCatching { sh("cmd wifi set-verbose-logging disabled; service call ethernet 13 i32 0; cmd wifi set-wifi-enabled disabled; cmd phone data enable", 15_000) }
            }
            return
        }
        if (!explicitSwitch && hw.wifiMode != "host_mirror") return

        if (!explicitSwitch) {
            val status = runCatching { sh("cmd wifi status", 5_000) }.getOrDefault("")
            if ("Wifi is enabled" !in status) {
                runCatching { sh("cmd phone data enable", 8_000) }
                return
            }
        } else {
            runCatching { sh("cmd wifi set-verbose-logging disabled; service call ethernet 13 i32 0; cmd phone data enable; cmd wifi set-wifi-enabled enabled; sleep 1", 12_000) }
        }

        val snap = hwBridge?.syncWifiNow()
        val targetSsid = when {
            hw.wifiMode == "simulated" -> hw.wifiSsid.takeIf { it.isNotBlank() }
            snap?.connected == true -> snap.activeSsid?.takeIf { it.isNotBlank() }
            else -> null
        }
        val forgetCmd = "for n in \$(cmd wifi list-networks 2>/dev/null | awk 'NR>1{print \$1}'); do cmd wifi forget-network \"\$n\"; done"
        val wifiCmd = if (targetSsid != null) {
            val safe = targetSsid.replace("\r", "").replace("\n", "").replace("\u0000", "")
            val quoted = "'" + safe.replace("'", "'\"'\"'") + "'"
            "cmd wifi start-scan; sleep 1; cmd wifi connect-network $quoted open"
        } else {
            "$forgetCmd; cmd wifi start-scan; cmd phone data enable"
        }
        runCatching { sh(wifiCmd, 15_000) }
    }

    private suspend fun shSafe(cmd: String, timeoutMs: Long): String? = try {
        sh(cmd, timeoutMs)
    } catch (e: CancellationException) {
        throw e
    } catch (_: Throwable) {
        null
    }

    /** Runs a shell command line in the guest as root. Returns "exit=N" and the output. */
    private suspend fun sh(cmd: String, timeoutMs: Long): String {
        val h = helper ?: throw IOException("The machine is not running")
        val id = vm?.id ?: throw IOException("The machine is not running")
        val r = h.request("exec", id, timeoutMs.toString(), "sh", "-c", cmd, timeoutMs = timeoutMs + 5_000)
        if (!r.ok) throw IOException(r.payload.ifBlank { "The guest did not run the command" })
        return r.payload
    }

    private fun exitOk(out: String) = out.lineSequence().firstOrNull() == "exit=0"

    /**
     * Runs a package-manager command as the guest's shell user (uid 2000). The helper's own exec
     * runs as the fake root of the container, and binderd forwards that uid to system_server, so
     * `pm install` is refused with a SecurityException. nb-runas drops to shell first, which is
     * the same uid adb uses inside the guest.
     */
    private suspend fun pm(cmd: String, timeoutMs: Long): String {
        val viaShell = runCatching { sh("nb-runas 2000 pm $cmd", timeoutMs) }.getOrNull()
        if (viaShell != null) {
            val first = viaShell.lineSequence().firstOrNull().orEmpty()
            if (first != "exit=126" && first != "exit=127") return viaShell
        }
        return sh("pm $cmd", timeoutMs)
    }

    override suspend fun installApk(vmId: String, apks: List<File>): Result<String> = withContext(Dispatchers.IO) {
        runCatching {
            if (state.value !is VmState.Running) throw IOException("Start the machine first")
            if (apks.isEmpty()) throw IOException("No APK was given")
            for (apk in apks) if (!apk.isFile) throw IOException("Missing APK: ${apk.name}")
            HostApps.cpuMismatch(apks, guestAbis())?.let { throw IOException(it) }
            // The guest's /data is a folder of this app, so the APKs are staged there directly.
            val stage = File(guestDir(vmId), "rootless/data/local/tmp/nestbox-${System.currentTimeMillis()}")
            if (!stage.mkdirs()) throw IOException("Could not stage the APK in the machine")
            stage.setReadable(true, false)
            stage.setExecutable(true, false)
            try {
                val names = apks.mapIndexed { i, f ->
                    val n = if (i == 0) "base.apk" else "split_$i.apk"
                    f.copyTo(File(stage, n), overwrite = true).setReadable(true, false)
                    n
                }
                val g = "/data/local/tmp/${stage.name}"
                val size = names.associateWith { File(stage, it).length() }
                val out = if (names.size == 1) pm("install -r -t -S ${size["base.apk"]} < $g/base.apk", 240_000)
                else {
                    val created = pm("install-create -r -t", 30_000)
                    val session = Regex("""\[(\d+)]""").find(created)?.groupValues?.get(1)
                        ?: throw IOException(pmError(created))
                    for (n in names) {
                        val w = pm("install-write -S ${size[n]} $session $n - < $g/$n", 180_000)
                        if ("Success" !in w) {
                            runCatching { pm("install-abandon $session", 15_000) }
                            throw IOException(pmError(w))
                        }
                    }
                    pm("install-commit $session", 240_000)
                }
                if ("Success" !in out) throw IOException(pmError(out))
                "Success"
            } finally {
                stage.deleteRecursively()
            }
        }
    }

    private suspend fun guestAbis(): List<String> =
        runCatching { sh("getprop ro.product.cpu.abilist", 10_000) }.getOrDefault("").lineSequence().drop(1).firstOrNull()
            .orEmpty().trim().split(',').filter { it.isNotEmpty() }

    /** The package manager's answer, in plain words where it is a common one. */
    private fun pmError(out: String): String {
        val last = out.lineSequence().drop(1).map { it.trim() }.lastOrNull { it.isNotEmpty() } ?: return "The package manager refused the app"
        val release = vm?.let { GuestProps.release(Catalog.rom(it.romId).sdk) }
        return when {
            "NO_MATCHING_ABIS" in last -> "This app is for another processor type (32-bit or 64-bit) than this machine"
            "OLDER_SDK" in last -> "This app needs a newer Android than this machine's ($release)"
            "MISSING_SPLIT" in last -> "This APK is only one part of the app. Use its full bundle (.apks or .xapk)"
            "UPDATE_INCOMPATIBLE" in last -> "The machine has this app from another source. Uninstall it there first"
            "INSUFFICIENT_STORAGE" in last -> "Not enough free storage"
            else -> last
        }
    }

    override suspend fun applySpoof(vmId: String, spoof: SpoofProfile): Result<Unit> = runCatching {
        val v = vm ?: throw IOException("The machine is not running")
        vm = v.copy(spoof = spoof)
        // Device identity and the rest apply from the next start.
        GuestProps.writeOverlay(guestDir(vmId), Catalog.rom(v.romId), settings.lowMemory, vm!!, context.applicationInfo.nativeLibraryDir, context.assets, GuestCamera.describe(context))
        hwBridge?.updateConfig(vm!!)
        if (state.value !is VmState.Running) return@runCatching
        val out = sh(Spoof.liveCommands(spoof).joinToString(" && "), 20_000)
        if (!exitOk(out)) throw IOException(out.lineSequence().drop(1).lastOrNull { it.isNotBlank() } ?: "The guest refused the region settings")
        startLocation(spoof)
    }

    override suspend fun applyHardware(vmId: String, hardware: HardwareProfile): Result<Unit> = runCatching {
        val v = vm ?: throw IOException("The machine is not running")
        val updated = v.copy(hardware = hardware)
        vm = updated
        GuestProps.writeOverlay(guestDir(vmId), Catalog.rom(updated.romId), settings.lowMemory, updated, context.applicationInfo.nativeLibraryDir, context.assets, GuestCamera.describe(context))
        hwBridge?.updateConfig(updated)
        if (state.value is VmState.Running) {
            startLocation(updated.spoof)
            applyNetworkTransport(updated)
            applyHardwareRuntime(updated.hardware)
        }
    }

    private var locationJob: Job? = null

    /**
     * Location through Android's test providers ("cmd location", Android 12 and later), run as
     * the shell user that holds the mock-location permission. Refreshed every few seconds so apps
     * that ask for updates keep getting them.
     */
    private fun startLocation(p: SpoofProfile) {
        locationJob?.cancel()
        val v = vm ?: return
        if (Catalog.rom(v.romId).sdk < 31) return
        val hw = v.hardware
        val lat = p.lat
        val lng = p.lng
        val providers = listOf("gps", "network")
        val removeMockCmd = providers.joinToString("; ") { "nb-runas 2000 cmd location providers remove-test-provider $it 2>/dev/null" }
        if (hw.locationMode == "off") {
            locationJob = scope.launch { shSafe(removeMockCmd + "; cmd location set-location-enabled false", 15_000) }
            return
        }
        locationJob = scope.launch {
            // A native GNSS HAL takes fixes from the hardware bridge (host GPS or the spoof profile);
            // never install mock test-providers over it or LocationManager stops polling HwBridgeServer.
            val checkCmd = "[ \"\$(getprop init.svc.vos-gnss)\" = \"running\" ] || " +
                "service check android.hardware.gnss.IGnss/default 2>/dev/null | grep -q 'found'; echo \"RC=\$?\""
            var checkOut = shSafe(checkCmd, 12_000)
            if (checkOut == null || !checkOut.contains("RC=0")) {
                delay(400)
                ensureActive()
                checkOut = shSafe(checkCmd, 12_000)
            }
            ensureActive()
            val hasNativeGnss = checkOut == null || checkOut.contains("RC=0")
            if (hasNativeGnss) {
                shSafe("$removeMockCmd; cmd location set-location-enabled true", 15_000)
                return@launch
            }
            // No native GNSS: only the spoofed coordinates can be delivered, through mock test providers.
            val hasSpoof = hw.locationMode == "spoof" || hw.locationMode == "auto"
            if (!hasSpoof || lat == null || lng == null) {
                runCatching { sh(removeMockCmd + "; cmd location set-location-enabled true", 15_000) }
                return@launch
            }
            val at = String.format(Locale.ROOT, "%.6f,%.6f", lat, lng)
            val setup = listOf("appops set com.android.shell android:mock_location allow", "cmd location set-location-enabled true") +
                providers.flatMap {
                    listOf(
                        "nb-runas 2000 cmd location providers add-test-provider $it",
                        "nb-runas 2000 cmd location providers set-test-provider-enabled $it true",
                    )
                }
            runCatching { sh(setup.joinToString("; "), 20_000) }
            val update = providers.joinToString("; ") { "nb-runas 2000 cmd location providers set-test-provider-location $it --location $at --accuracy 5" }
            while (isActive && state.value is VmState.Running) {
                runCatching { sh(update, 10_000) }
                delay(5_000)
            }
        }
    }
    private var paused = false

    /** Battery preset: freeze the guest while its screen is minimized (CPU and battery, not RAM). */
    override suspend fun screenshot(vmId: String): Result<File> = withContext(Dispatchers.IO) {
        runCatching {
            val name = "data/local/tmp/nestbox-frame.png"
            val f = File(guestDir(vmId), "rootless/$name")
            f.delete()
            // Through init: a command from the helper runs outside the guest's session, where
            // screencap finds neither its libraries nor the display.
            val out = sh(
                "setprop ctl.start nestbox-frame; i=0; while [ \$i -lt 60 ]; do sleep 0.1; i=\$((i+1)); " +
                    "[ -s /$name ] && [ \"\$(getprop init.svc.nestbox-frame)\" = stopped ] && exit 0; done; exit 1", 10_000,
            )
            if (!exitOk(out)) throw IOException("No screenshot: ${out.take(200)}")
            f
        }
    }

    override fun setVisible(vmId: String, visible: Boolean) {
        val v = vm ?: return
        if (v.preset != "battery" || state.value !is VmState.Running) return
        val h = helper ?: return
        if (!visible && !paused) {
            paused = true
            scope.launch { h.request("pause", vmId) }
        } else if (visible && paused) {
            paused = false
            scope.launch {
                h.request("resume", vmId)
                startBatterySync()
            }
        }
    }

    /** While booting: shows the guest's kernel log and stops a crash loop instead of spinning forever. */
    private suspend fun watchBoot(vm: VmConfig) {
        val started = System.currentTimeMillis()
        val kmsg = File(guestDir(vm.id), "rootless/rootfs/dev/kmsg")
        var shown = 0
        var lastSize = -1L
        var lastChange = started
        while (scope.isActive && state.value is VmState.Booting) {
            delay(2000)
            val size = kmsg.length()
            if (size != lastSize) {
                lastSize = size
                lastChange = System.currentTimeMillis()
            } else if (usedGpu && System.currentTimeMillis() - lastChange > 90_000) {
                // A GPU the phone cannot drive often stalls the boot instead of crashing it.
                return gpuFallback("the boot stopped at the GPU")
            } else if (System.currentTimeMillis() - lastChange > 5 * 60_000) {
                return fail("The guest stopped making progress (no new boot messages for 5 minutes)")
            }
            val lines = BootLogs.tail(kmsg, 400)
            val zygoteStarts = lines.count { "starting service 'zygote'" in it }
            val fresh = lines.takeLast(6).filter { it.isNotBlank() }
            if (fresh.isNotEmpty() && lines.size != shown) {
                shown = lines.size
                val elapsed = (System.currentTimeMillis() - started) / 1000f
                fresh.takeLast(2).forEach { line(it.substringAfter("> ").take(160), (0.5f + elapsed / 600f).coerceAtMost(0.95f)) }
            }
            // Mali: the GPU buffers it shares are read-only, so the guest's ANGLE can't allocate and
            // SurfaceFlinger crash-loops while the GPU server stays up (issue #4). Same cure.
            val sfCrashes = lines.count { "Service 'surfaceflinger'" in it && "received signal" in it }
            if (usedGpu && (sfCrashes >= 3 || zygoteStarts >= 8)) {
                // A new job: gpuFallback cancels this watchdog.
                scope.launch { gpuFallback("SurfaceFlinger keeps crashing with GPU acceleration") }
                return
            }
            if (zygoteStarts >= 8) return fail("The guest keeps restarting (zygote crashed $zygoteStarts times)")
            if (System.currentTimeMillis() - started > 15 * 60_000) return fail("The guest did not finish booting in 15 minutes")
        }
    }

    /**
     * Some phones' Vulkan drivers can't run the GPU server (Galaxy A32, Mali-G52: vkCreateInstance
     * not found), or share buffers the guest can't map (Mali-G615, issue #4). Instead of failing, boot again with software rendering, and keep doing so for
     * this ROM until the app is updated (a new version tries the GPU once more).
     */
    private suspend fun gpuFallback(message: String) {
        val v = vm ?: return fail(message)
        // Detach the old engine first: its exit events must not fail the software retry.
        val old = helper
        helper = null
        gpuPrefs.edit().putInt(GPU_FAILED + v.romId, versionCode()).apply()
        line("[nestbox] $message: retrying with software rendering", 0.44f)
        watchdog?.cancel()
        closeDisplay()
        old?.let {
            runCatching { it.request("stop", v.id, timeoutMs = 30_000) }
            runCatching { it.request("quit", timeoutMs = 8_000) }
            it.destroy()
        }
        // The GPU attempt's crash lines must not count against the new boot.
        runCatching { File(guestDir(v.id), "rootless/rootfs/dev/kmsg").takeIf { it.isFile }?.writeText("") }
        start(v, null)
    }

    private fun versionCode() = context.packageManager.getPackageInfo(context.packageName, 0).longVersionCode.toInt()

    private suspend fun fail(message: String) {
        if (state.value is VmState.Failed) return
        val v = vm
        line("[nestbox] $message", 1f)
        var dir: String? = null
        if (v != null && settings.saveBootLogs) {
            line("[nestbox] saving logs…", 1f)
            dir = collectLogs(v, message)
            line(if (dir != null) "[nestbox] logs saved to $dir" else "[nestbox] could not save logs", 1f)
        }
        state.value = VmState.Failed(message, dir, synchronized(log) { log.toList() })
        wifiSyncJob?.cancel()
        vibrateJob?.cancel()
        hwBridge?.stop()
        hwBridge = null
        runCatching { helper?.request("kill", v?.id.orEmpty(), timeoutMs = 10_000) }
        closeDisplay()
    }

    private suspend fun collectLogs(v: VmConfig, message: String): String? {
        val h = helper
        val guest = guestDir(v.id)
        val texts = LinkedHashMap<String, String>()
        texts["summary.txt"] = buildString {
            appendLine("Nestbox ${context.packageManager.getPackageInfo(context.packageName, 0).versionName}")
            appendLine("Machine: ${v.name} (${v.id}) · Modern · ${v.romId} · ${v.preset} · ${v.res}")
            appendLine("Phone: ${host.deviceName} · ${host.osVersion} · ${host.socName} · ${host.gpu}")
            appendLine("GPU acceleration: ${settings.gpuAcceleration} (used: $usedGpu)")
            appendLine("Failure: $message")
        }
        if (h != null) {
            runCatching { h.request("diag", v.id, timeoutMs = 15_000) }.getOrNull()?.let { texts["diag.txt"] = it.payload }
            // The guest's own logcat explains crashes; it works as long as the guest's logd is up.
            runCatching { h.request("exec", v.id, "15000", "logcat", "-d", "-b", "all", timeoutMs = 20_000) }.getOrNull()
                ?.let { texts["guest-logcat.txt"] = it.payload }
            texts["engine-stderr.txt"] = h.stderrTail()
        }
        texts["nestbox-boot.txt"] = synchronized(log) { log.joinToString("\n") }
        return BootLogs.save(
            context, v.name, texts,
            mapOf(
                "engine-logs" to File(guest, "rootless/logs"),
                "kmsg.txt" to File(guest, "rootless/rootfs/dev/kmsg"),
                "tombstones" to File(guest, "rootless/data/tombstones"),
                "anr" to File(guest, "rootless/data/anr"),
            ),
        )
    }

    private fun openDisplay() {
        val v = vm ?: return
        val s = surface ?: return
        if (!VineRuntime.isLoaded) return
        val fb = File(guestDir(v.id), "shared/vinefb")
        if (!fb.exists()) return
        if (display == 0L) {
            display = VineRuntime.openDisplay(fb.path)
            if (display == 0L) return
            VineRuntime.setDisplayFrameRate(display, Catalog.preset(v.preset).fps)
        }
        VineRuntime.attachSurface(display, s)
        VineRuntime.startRendering(display)
    }

    private fun closeDisplay() {
        if (display != 0L) {
            runCatching { VineRuntime.stopRendering(display) }
            runCatching { VineRuntime.closeDisplay(display) }
            display = 0L
        }
    }

    override fun attachSurface(vmId: String, surface: Surface?, width: Int, height: Int) {
        this.surface = surface
        viewW = width
        viewH = height
        if (surface == null) {
            if (display != 0L) runCatching { VineRuntime.detachSurface(display) }
        } else openDisplay()
    }

    override fun sendInput(vmId: String, ev: MotionEvent) {
        val h = helper ?: return
        if (viewW <= 0 || viewH <= 0) return
        val masked = ev.actionMasked
        val sb = StringBuilder("touch ").append(masked).append(' ').append(ev.actionIndex).append(' ').append(ev.pointerCount)
        for (i in 0 until ev.pointerCount) {
            sb.append(' ').append(ev.getPointerId(i)).append(' ')
            sb.append(String.format(Locale.ROOT, "%.4f %.4f", (ev.getX(i) / viewW).coerceIn(0f, 1f), (ev.getY(i) / viewH).coerceIn(0f, 1f)))
        }
        h.send("agent_send", vmId, sb.toString())
    }

    override fun sendKey(vmId: String, keycode: Int) {
        val h = helper ?: return
        h.send("agent_send", vmId, "key $keycode 1")
        h.send("agent_send", vmId, "key $keycode 0")
    }

    override suspend fun exec(vmId: String, cmd: String): Result<String> = runCatching { sh(cmd, 20_000) }

    override suspend fun stop(vmId: String) {
        watchdog?.cancel()
        homeJob?.cancel()
        compileJob?.cancel()
        bridge?.stop()
        camera?.stop()
        locationJob?.cancel()
        batteryJob?.cancel()
        wifiSyncJob?.cancel()
        vibrateJob?.cancel()
        hwBridge?.stop()
        hwBridge = null
        // Powered off while still starting (a stuck boot): keep the logs that show where it hung.
        val v = vm
        if (v != null && state.value is VmState.Booting && settings.saveBootLogs) {
            runCatching { collectLogs(v, "Powered off while starting") }
        }
        closeDisplay()
        helper?.let {
            runCatching { it.request("stop", vmId, timeoutMs = 30_000) }
            runCatching { it.request("quit", timeoutMs = 8_000) }
            it.destroy()
        }
        helper = null
        if (app.nestbox.BuildConfig.TAWC_STATS) runCatching { saveStats(vmId) }
        if (state.value !is VmState.Failed) state.value = VmState.Stopped
    }

    override fun state(vmId: String): StateFlow<VmState> = state

    override fun health(vmId: String): Flow<Health> = flow {
        var lastFrames = -1L
        var lastAt = 0L
        while (true) {
            val ram = ProcUtil.pssBytes(ProcUtil.descendants(android.os.Process.myPid()) + android.os.Process.myPid())
            var fps = -1
            val handle = display
            if (handle != 0L && VineRuntime.isLoaded) {
                val info = runCatching { VineRuntime.displayInfo(handle) }.getOrNull()
                val drawn = info?.getOrNull(5) ?: -1L
                val now = System.currentTimeMillis()
                if (lastFrames >= 0 && now > lastAt) fps = ((drawn - lastFrames) * 1000 / (now - lastAt)).toInt().coerceAtLeast(0)
                lastFrames = drawn
                lastAt = now
            }
            emit(Health(fps = fps, tempC = host.tempC(), ramBytes = ram, throttled = false))
            delay(3000)
        }
    }

    override suspend fun reconnect(vm: VmConfig) = state.value is VmState.Running

    /** Measurement builds: the run's tawcroot statistics to /sdcard/Nestbox/logs (read with scripts/read_stats.py). */
    private fun saveStats(vmId: String) {
        val src = File(guestDir(vmId), "rootless/tawcroot-stats")
        if (!src.isFile || src.length() == 0L) return
        val v = vm
        val stamp = java.text.SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(java.util.Date())
        @Suppress("DEPRECATION")
        val dir = File(android.os.Environment.getExternalStorageDirectory(), "Nestbox/logs").apply { mkdirs() }
        val base = "stats-$vmId-$stamp"
        src.copyTo(File(dir, "$base.bin"), overwrite = true)
        val secs = (android.os.SystemClock.elapsedRealtime() - startedAt) / 1000
        File(dir, "$base.txt").writeText(
            buildString {
                appendLine("seconds=$secs")
                appendLine("rom=${v?.romId}")
                appendLine("preset=${v?.preset}")
                appendLine("res=${v?.res}")
                appendLine("gpu=${settings.gpuAcceleration}")
                appendLine("lowMemory=${settings.lowMemory}")
                appendLine("phone=${host.deviceName} · ${host.socName} · ${host.ramGb} GB · ${host.osVersion}")
                appendLine("app=${app.nestbox.BuildConfig.VERSION_NAME}")
            }
        )
    }

    private fun nativeLib(name: String) = File(context.applicationInfo.nativeLibraryDir, name).path

    companion object {
        /** In the machine's folder once its images are not needed any more (read by the helper too). */
        private const val ID_APPLIED = "nestbox.android_id"
        private const val UNPACKED = "nestbox.unpacked"
        private const val GPU_FAILED = "gpu_failed_version_" // + ROM id: one ROM's failure must not slow the others
        val KEYS = intArrayOf(KeyEvent.KEYCODE_BACK, KeyEvent.KEYCODE_HOME, KeyEvent.KEYCODE_APP_SWITCH)
        private val GMS_PACKAGES = listOf("com.google.android.gms", "com.google.android.gsf", "com.android.vending")
    }
}
