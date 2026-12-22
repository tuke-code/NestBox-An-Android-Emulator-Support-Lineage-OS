package app.nestbox.overlay

import android.app.Service
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.pm.ServiceInfo
import android.content.res.Configuration
import android.graphics.PixelFormat
import android.graphics.Bitmap
import android.graphics.Rect
import android.graphics.drawable.GradientDrawable
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.provider.Settings
import android.view.Gravity
import android.view.KeyEvent
import android.view.MotionEvent
import android.view.ViewConfiguration
import android.view.WindowManager
import android.widget.FrameLayout
import android.widget.TextView
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.core.animateDpAsState
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.tween
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.slideInHorizontally
import androidx.compose.animation.slideOutHorizontally
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.detectHorizontalDragGestures
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.selection.SelectionContainer
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.BiasAlignment
import androidx.compose.ui.ExperimentalComposeUiApi
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.hapticfeedback.HapticFeedbackType
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.input.pointer.pointerInteropFilter
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.ui.platform.ComposeView
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalHapticFeedback
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.core.app.ServiceCompat
import androidx.core.content.ContextCompat
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleRegistry
import androidx.lifecycle.ViewModelStore
import androidx.lifecycle.ViewModelStoreOwner
import androidx.lifecycle.setViewTreeLifecycleOwner
import androidx.lifecycle.setViewTreeViewModelStoreOwner
import androidx.savedstate.SavedStateRegistry
import androidx.savedstate.SavedStateRegistryController
import androidx.savedstate.SavedStateRegistryOwner
import androidx.savedstate.setViewTreeSavedStateRegistryOwner
import app.nestbox.MainActivity
import app.nestbox.NestboxApp
import app.nestbox.bridge.SharedFolder
import app.nestbox.engine.VmState
import app.nestbox.service.Notifications
import app.nestbox.ui.HostApp
import app.nestbox.ui.hostApps
import app.nestbox.ui.components.NbIcon
import app.nestbox.ui.components.NbIcons
import app.nestbox.ui.components.StatusDot
import app.nestbox.ui.theme.Nb
import app.nestbox.ui.theme.NestboxTheme
import app.nestbox.ui.theme.mono
import app.nestbox.ui.theme.ui
import app.nestbox.vm.Catalog
import app.nestbox.vm.Health
import app.nestbox.vm.VmConfig
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.collectLatest
import kotlinx.coroutines.isActive
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File
import java.io.IOException
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import kotlin.math.abs
import kotlin.math.hypot
import kotlin.coroutines.resume
import kotlin.math.roundToInt

private enum class HoverMode { Edge, Expanded }
private enum class HoverTab(val label: String) { Info("系统"), Apps("应用"), Files("文件"), Tools("工具") }
private enum class EdgeDragPhase { None, Vertical, Free, Opened }

/** Lifecycle/SavedState/ViewModelStore owners so Compose can render inside a WindowManager overlay. */
private class OverlayLifecycleOwner : SavedStateRegistryOwner, ViewModelStoreOwner {
    private val lifecycleRegistry = LifecycleRegistry(this)
    private val savedStateController = SavedStateRegistryController.create(this)
    private val store = ViewModelStore()

    override val lifecycle: Lifecycle get() = lifecycleRegistry
    override val savedStateRegistry: SavedStateRegistry get() = savedStateController.savedStateRegistry
    override val viewModelStore: ViewModelStore get() = store

    fun attach() {
        savedStateController.performRestore(null)
        lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_CREATE)
        lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_START)
        lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_RESUME)
    }

    fun detach() {
        lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_PAUSE)
        lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_STOP)
        lifecycleRegistry.handleLifecycleEvent(Lifecycle.Event.ON_DESTROY)
        store.clear()
    }
}

/**
 * VOS-style floating edge sidebar shown while a machine runs (ported from GreyCodeNetwork/VOS).
 * A slim handle on the screen edge can be dragged, tapped or swiped inward; the panel shows the
 * system info, host app installs and the shared folder, plus Enter/Home/Back/Stop controls.
 */
class HoverSidebarService : Service() {
    private val app by lazy { application as NestboxApp }
    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    private lateinit var wm: WindowManager
    private var view: FrameLayout? = null
    private var owner: OverlayLifecycleOwner? = null
    private lateinit var lp: WindowManager.LayoutParams

    private val prefs by lazy { getSharedPreferences(PREF_NAME, MODE_PRIVATE) }

    private var mode by mutableStateOf(HoverMode.Edge)
    private var dockedRight by mutableStateOf(true)
    private var barYFraction by mutableFloatStateOf(DEFAULT_Y_FRACTION)
    private var handleAwake by mutableStateOf(true)
    private var awakeTick by mutableIntStateOf(0)
    private var isDraggingHandle by mutableStateOf(false)
    private var collapseTrigger by mutableIntStateOf(0)
    private var panelInteractTick by mutableIntStateOf(0)
    private var selectedVmId by mutableStateOf<String?>(null)
    private var runningVms by mutableStateOf<List<VmConfig>>(emptyList())
    private var hudEnabled by mutableStateOf(false)
    private var hudView: TextView? = null
    private var hudJob: Job? = null

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        wm = getSystemService(WindowManager::class.java)
        dockedRight = prefs.getBoolean(KEY_DOCKED_RIGHT, true)
        barYFraction = prefs.getFloat(KEY_BAR_Y_FRAC, DEFAULT_Y_FRACTION).coerceIn(MIN_Y_FRAC, MAX_Y_FRAC)
        hudEnabled = prefs.getBoolean(KEY_FPS_HUD, false)
        observeRunningState()
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val currentName = intent?.getStringExtra(EXTRA_VM_NAME) ?: runningVms.firstOrNull()?.name ?: "虚拟机"
        ServiceCompat.startForeground(
            this, NOTIFICATION_ID,
            Notifications.hover(this, currentName),
            ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE,
        )
        if (!Settings.canDrawOverlays(this) || !app.settings.settings.value.hoverSidebar) {
            stopSelf()
            return START_NOT_STICKY
        }
        refreshRunningVms()
        if (runningVms.isEmpty()) {
            stopSelf()
            return START_NOT_STICKY
        }
        ensureOverlayAttached()
        return START_NOT_STICKY
    }

    override fun onConfigurationChanged(newConfig: Configuration) {
        super.onConfigurationChanged(newConfig)
        if (view != null) applyLayoutForMode(mode)
    }

    override fun onDestroy() {
        detachOverlay()
        scope.cancel()
        super.onDestroy()
    }

    private fun observeRunningState() {
        scope.launch {
            while (isActive) {
                if (!app.settings.settings.value.hoverSidebar || !Settings.canDrawOverlays(this@HoverSidebarService)) {
                    stopSelf()
                    break
                }
                refreshRunningVms()
                if (runningVms.isEmpty()) {
                    stopSelf()
                    break
                }
                delay(1000)
            }
        }
    }

    private fun refreshRunningVms() {
        val active = app.repo.vms.value.filter { app.engine.state(it.id).value == VmState.Running }
        runningVms = active
        if (active.none { it.id == selectedVmId }) {
            selectedVmId = active.firstOrNull()?.id
            if (hudEnabled) applyHud(selectedVmId)
        }
    }

    /** Shows or hides the small FPS chip over everything while the machine is on screen. */
    private fun applyHud(vmId: String?) {
        hudJob?.cancel()
        hudJob = null
        if (!hudEnabled || vmId == null || !Settings.canDrawOverlays(this)) {
            hudView?.let { runCatching { wm.removeView(it) } }
            hudView = null
            return
        }
        if (hudView == null) {
            val d = resources.displayMetrics.density
            val tv = TextView(this).apply {
                text = "FPS —"
                setTextColor(android.graphics.Color.parseColor("#7BE3A0"))
                textSize = 11f
                typeface = android.graphics.Typeface.MONOSPACE
                setPadding((10 * d).roundToInt(), (4 * d).roundToInt(), (10 * d).roundToInt(), (4 * d).roundToInt())
                background = GradientDrawable().apply {
                    cornerRadius = 50f * d
                    setColor(0xCC111116.toInt())
                }
            }
            val hudLp = WindowManager.LayoutParams(
                WindowManager.LayoutParams.WRAP_CONTENT,
                WindowManager.LayoutParams.WRAP_CONTENT,
                WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE or
                    WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                PixelFormat.TRANSLUCENT,
            ).apply {
                gravity = Gravity.TOP or Gravity.START
                x = (12 * d).roundToInt()
                y = (36 * d).roundToInt()
            }
            runCatching { wm.addView(tv, hudLp) }
            hudView = tv
        }
        hudJob = scope.launch {
            app.engine.health(vmId).collect { h -> hudView?.text = if (h.fps > 0) "FPS ${h.fps}" else "FPS —" }
        }
    }

    private fun edgeBoundsPx(): Pair<Int, Int> {
        val d = resources.displayMetrics.density
        return (EDGE_HIT_W_DP * d).roundToInt() to (EDGE_HIT_H_DP * d).roundToInt()
    }

    private fun edgeYRangePx(hitH: Int): IntRange {
        val dm = resources.displayMetrics
        val minY = (48 * dm.density).roundToInt()
        val maxY = (dm.heightPixels - hitH - (56 * dm.density).roundToInt()).coerceAtLeast(minY)
        return minY..maxY
    }

    private fun edgeYForFraction(hitH: Int): Int {
        val range = edgeYRangePx(hitH)
        return (range.first + ((range.last - range.first) * barYFraction).roundToInt()).coerceIn(range.first, range.last)
    }

    private fun edgeXForSide(hitW: Int, right: Boolean): Int {
        val dm = resources.displayMetrics
        return if (right) (dm.widthPixels - hitW).coerceAtLeast(0) else 0
    }

    private fun ensureOverlayAttached() {
        if (view != null) return
        val (hitW, hitH) = edgeBoundsPx()
        lp = WindowManager.LayoutParams(
            WindowManager.LayoutParams.WRAP_CONTENT,
            WindowManager.LayoutParams.WRAP_CONTENT,
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
            PixelFormat.TRANSLUCENT,
        ).apply {
            gravity = Gravity.TOP or Gravity.START
            x = edgeXForSide(hitW, dockedRight)
            y = edgeYForFraction(hitH)
        }

        val life = OverlayLifecycleOwner().apply { attach() }
        val host = object : FrameLayout(this) {
            override fun dispatchKeyEvent(event: KeyEvent): Boolean {
                if (event.keyCode == KeyEvent.KEYCODE_BACK && event.action == KeyEvent.ACTION_UP && !event.isCanceled && mode == HoverMode.Expanded) {
                    requestCollapse()
                    return true
                }
                return super.dispatchKeyEvent(event)
            }
        }.apply {
            setViewTreeLifecycleOwner(life)
            setViewTreeViewModelStoreOwner(life)
            setViewTreeSavedStateRegistryOwner(life)
        }
        val cv = ComposeView(this).apply {
            setViewTreeLifecycleOwner(life)
            setViewTreeViewModelStoreOwner(life)
            setViewTreeSavedStateRegistryOwner(life)
            setContent {
                NestboxTheme { HoverRoot() }
            }
        }
        host.addView(cv, FrameLayout.LayoutParams(FrameLayout.LayoutParams.WRAP_CONTENT, FrameLayout.LayoutParams.WRAP_CONTENT))
        owner = life
        view = host
        wm.addView(host, lp)
        updateSystemGestureExclusion()
    }

    private fun detachOverlay() {
        hudJob?.cancel()
        hudJob = null
        hudView?.let { runCatching { wm.removeView(it) } }
        hudView = null
        view?.let { v -> runCatching { wm.removeView(v) } }
        view = null
        owner?.detach()
        owner = null
    }

    private fun wakeHandle() {
        handleAwake = true
        awakeTick++
    }

    private fun requestCollapse() {
        if (mode == HoverMode.Expanded) collapseTrigger++
    }

    private fun updateSystemGestureExclusion() {
        val host = view ?: return
        host.post {
            val h = view ?: return@post
            h.systemGestureExclusionRects = if (mode == HoverMode.Edge && h.width > 0 && h.height > 0) {
                listOf(Rect(0, 0, h.width, h.height))
            } else emptyList()
        }
    }

    private fun applyLayoutForMode(next: HoverMode) {
        val (hitW, hitH) = edgeBoundsPx()
        mode = next
        when (next) {
            HoverMode.Edge -> {
                lp.width = WindowManager.LayoutParams.WRAP_CONTENT
                lp.height = WindowManager.LayoutParams.WRAP_CONTENT
                lp.flags = WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                lp.x = edgeXForSide(hitW, dockedRight)
                lp.y = edgeYForFraction(hitH)
            }
            HoverMode.Expanded -> {
                collapseTrigger = 0
                isDraggingHandle = false
                lp.width = WindowManager.LayoutParams.MATCH_PARENT
                lp.height = WindowManager.LayoutParams.MATCH_PARENT
                lp.flags = WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                lp.softInputMode = WindowManager.LayoutParams.SOFT_INPUT_ADJUST_NOTHING
                lp.x = 0
                lp.y = 0
            }
        }
        view?.let { host ->
            val childLp = host.getChildAt(0)?.layoutParams
            if (childLp != null) {
                val targetSize = if (next == HoverMode.Expanded) FrameLayout.LayoutParams.MATCH_PARENT else FrameLayout.LayoutParams.WRAP_CONTENT
                if (childLp.width != targetSize || childLp.height != targetSize) {
                    childLp.width = targetSize
                    childLp.height = targetSize
                    host.getChildAt(0)?.layoutParams = childLp
                }
            }
            runCatching { wm.updateViewLayout(host, lp) }
        }
        if (next == HoverMode.Edge) wakeHandle()
        updateSystemGestureExclusion()
    }

    private fun moveEdgeFreely(targetX: Int, targetY: Int, hitW: Int, hitH: Int) {
        val dm = resources.displayMetrics
        val yRange = edgeYRangePx(hitH)
        lp.x = targetX.coerceIn(0, (dm.widthPixels - hitW).coerceAtLeast(0))
        lp.y = targetY.coerceIn(yRange.first, yRange.last)
        view?.let { runCatching { wm.updateViewLayout(it, lp) } }
    }

    private fun moveEdgeVertically(targetY: Int, hitH: Int) {
        val yRange = edgeYRangePx(hitH)
        lp.y = targetY.coerceIn(yRange.first, yRange.last)
        view?.let { runCatching { wm.updateViewLayout(it, lp) } }
    }

    private fun snapEdgeToSideAndSave(hitW: Int, hitH: Int, snapByX: Boolean) {
        val dm = resources.displayMetrics
        val yRange = edgeYRangePx(hitH)
        val span = (yRange.last - yRange.first).coerceAtLeast(1)
        barYFraction = ((lp.y - yRange.first).toFloat() / span).coerceIn(MIN_Y_FRAC, MAX_Y_FRAC)
        if (snapByX) dockedRight = lp.x + hitW / 2 >= dm.widthPixels / 2
        lp.x = edgeXForSide(hitW, dockedRight)
        lp.y = edgeYForFraction(hitH)
        view?.let { runCatching { wm.updateViewLayout(it, lp) } }
        prefs.edit().putBoolean(KEY_DOCKED_RIGHT, dockedRight).putFloat(KEY_BAR_Y_FRAC, barYFraction).apply()
        updateSystemGestureExclusion()
    }

    @Composable
    private fun HoverRoot() {
        val list = runningVms
        val repoVms by app.repo.vms.collectAsState()
        val runningIds = remember(list) { list.map { it.id }.toSet() }
        val liveList = remember(repoVms, runningIds, list) { repoVms.filter { it.id in runningIds }.ifEmpty { list } }
        val activeVm = liveList.firstOrNull { it.id == selectedVmId } ?: liveList.firstOrNull() ?: return
        var health by remember(activeVm.id) { mutableStateOf<Health?>(null) }
        LaunchedEffect(activeVm.id) { app.engine.health(activeVm.id).collectLatest { health = it } }

        when (mode) {
            HoverMode.Edge -> HoverEdgeHandle { applyLayoutForMode(HoverMode.Expanded) }
            HoverMode.Expanded -> HoverSidebarOverlay(activeVm, liveList, health)
        }
    }

    private class EdgeTouchTracker {
        var downRawX = 0f
        var downRawY = 0f
        var startWinX = 0
        var startWinY = 0
        var startDockedRight = true
        var phase = EdgeDragPhase.None
        var longPressTask: Runnable? = null
    }

    @OptIn(ExperimentalComposeUiApi::class)
    @Composable
    private fun HoverEdgeHandle(onOpen: () -> Unit) {
        val density = LocalDensity.current
        val haptic = LocalHapticFeedback.current
        val mainHandler = remember { Handler(Looper.getMainLooper()) }
        val tracker = remember { EdgeTouchTracker() }
        val (hitW, hitH) = remember(resources.displayMetrics.density) { edgeBoundsPx() }
        val openSwipePx = with(density) { 18.dp.toPx() }
        val slop = remember { ViewConfiguration.get(this@HoverSidebarService).scaledTouchSlop.toFloat() }

        LaunchedEffect(awakeTick, isDraggingHandle, mode) {
            if (mode != HoverMode.Edge) return@LaunchedEffect
            handleAwake = true
            if (!isDraggingHandle) {
                delay(EDGE_DIM_DELAY_MS)
                if (!isDraggingHandle) handleAwake = false
            }
        }

        val barWidth by animateDpAsState(
            targetValue = when { isDraggingHandle -> 6.dp; handleAwake -> 4.5.dp; else -> 3.dp },
            animationSpec = tween(220), label = "barW",
        )
        val barHeight by animateDpAsState(
            targetValue = when { isDraggingHandle -> 80.dp; handleAwake -> 68.dp; else -> 52.dp },
            animationSpec = tween(220), label = "barH",
        )
        val barAlpha by animateFloatAsState(
            targetValue = when { isDraggingHandle -> 1f; handleAwake -> 0.88f; else -> 0.36f },
            animationSpec = tween(320), label = "barAlpha",
        )

        Box(
            Modifier
                .size(width = EDGE_HIT_W_DP.dp, height = EDGE_HIT_H_DP.dp)
                .onSizeChanged { updateSystemGestureExclusion() }
                .pointerInteropFilter { ev ->
                    when (ev.actionMasked) {
                        MotionEvent.ACTION_DOWN -> {
                            wakeHandle()
                            tracker.downRawX = ev.rawX
                            tracker.downRawY = ev.rawY
                            tracker.startWinX = lp.x
                            tracker.startWinY = lp.y
                            tracker.startDockedRight = dockedRight
                            tracker.phase = EdgeDragPhase.None
                            tracker.longPressTask?.let { mainHandler.removeCallbacks(it) }
                            val lpTask = Runnable {
                                if (tracker.phase == EdgeDragPhase.None) {
                                    tracker.phase = EdgeDragPhase.Free
                                    isDraggingHandle = true
                                    haptic.performHapticFeedback(HapticFeedbackType.LongPress)
                                }
                            }
                            tracker.longPressTask = lpTask
                            mainHandler.postDelayed(lpTask, 220L)
                            true
                        }
                        MotionEvent.ACTION_MOVE -> {
                            val dx = ev.rawX - tracker.downRawX
                            val dy = ev.rawY - tracker.downRawY
                            if (tracker.phase == EdgeDragPhase.None && hypot(dx, dy) > slop) {
                                tracker.longPressTask?.let { mainHandler.removeCallbacks(it) }
                                val inward = isInwardSwipe(tracker.startDockedRight, dx, dy, 0f, strictSlope = 1.25f)
                                if (inward) {
                                    if (abs(dx) >= openSwipePx) {
                                        tracker.phase = EdgeDragPhase.Opened
                                        onOpen()
                                    }
                                } else if (abs(dy) >= abs(dx) * 0.8f) {
                                    tracker.phase = EdgeDragPhase.Vertical
                                    isDraggingHandle = true
                                }
                            }
                            when (tracker.phase) {
                                EdgeDragPhase.Free -> moveEdgeFreely(tracker.startWinX + dx.roundToInt(), tracker.startWinY + dy.roundToInt(), hitW, hitH)
                                EdgeDragPhase.Vertical -> moveEdgeVertically(tracker.startWinY + dy.roundToInt(), hitH)
                                EdgeDragPhase.None -> if (isInwardSwipe(tracker.startDockedRight, dx, dy, openSwipePx, strictSlope = 1.15f)) {
                                    tracker.longPressTask?.let { mainHandler.removeCallbacks(it) }
                                    tracker.phase = EdgeDragPhase.Opened
                                    onOpen()
                                }
                                EdgeDragPhase.Opened -> Unit
                            }
                            true
                        }
                        MotionEvent.ACTION_UP -> {
                            tracker.longPressTask?.let { mainHandler.removeCallbacks(it) }
                            val dx = ev.rawX - tracker.downRawX
                            val dy = ev.rawY - tracker.downRawY
                            when (tracker.phase) {
                                EdgeDragPhase.Free, EdgeDragPhase.Vertical -> {
                                    val snapX = tracker.phase == EdgeDragPhase.Free
                                    isDraggingHandle = false
                                    snapEdgeToSideAndSave(hitW, hitH, snapByX = snapX)
                                }
                                EdgeDragPhase.None -> {
                                    val isTap = hypot(dx, dy) <= slop
                                    val isFlick = isInwardSwipe(tracker.startDockedRight, dx, dy, slop * 0.75f, strictSlope = 1.15f)
                                    if (isTap || isFlick) {
                                        tracker.phase = EdgeDragPhase.Opened
                                        onOpen()
                                    }
                                }
                                EdgeDragPhase.Opened -> Unit
                            }
                            tracker.phase = EdgeDragPhase.None
                            wakeHandle()
                            true
                        }
                        MotionEvent.ACTION_CANCEL -> {
                            tracker.longPressTask?.let { mainHandler.removeCallbacks(it) }
                            if (tracker.phase == EdgeDragPhase.Free || tracker.phase == EdgeDragPhase.Vertical) {
                                val snapX = tracker.phase == EdgeDragPhase.Free
                                isDraggingHandle = false
                                snapEdgeToSideAndSave(hitW, hitH, snapByX = snapX)
                            }
                            tracker.phase = EdgeDragPhase.None
                            wakeHandle()
                            true
                        }
                        else -> false
                    }
                },
            contentAlignment = when { isDraggingHandle -> Alignment.Center; dockedRight -> Alignment.CenterEnd; else -> Alignment.CenterStart },
        ) {
            Box(
                Modifier
                    .padding(start = if (isDraggingHandle || dockedRight) 0.dp else 2.dp, end = if (!isDraggingHandle && dockedRight) 2.dp else 0.dp)
                    .size(width = barWidth, height = barHeight)
                    .alpha(barAlpha)
                    .clip(RoundedCornerShape(50))
                    .background(if (isDraggingHandle) Nb.Accent else Color(0xFFF1F5FB))
                    .border(0.75.dp, Color.Black.copy(alpha = 0.28f), RoundedCornerShape(50)),
            )
        }
    }

    private fun isInwardSwipe(fromRight: Boolean, dx: Float, dy: Float, minHorizontalPx: Float, strictSlope: Float = 1.0f): Boolean {
        val inward = if (fromRight) dx < -minHorizontalPx else dx > minHorizontalPx
        return inward && abs(dx) >= abs(dy) * strictSlope
    }

    @Composable
    private fun HoverSidebarOverlay(vm: VmConfig, allRunning: List<VmConfig>, health: Health?) {
        var visible by remember { mutableStateOf(false) }
        var collapsing by remember { mutableStateOf(false) }
        var busy by remember { mutableStateOf(false) }

        fun beginCollapse() {
            if (!collapsing) {
                collapsing = true
                visible = false
            }
        }

        LaunchedEffect(Unit) {
            panelInteractTick++
            visible = true
        }
        LaunchedEffect(collapseTrigger) { if (collapseTrigger > 0) beginCollapse() }
        LaunchedEffect(collapsing) {
            if (collapsing) {
                delay(180)
                applyLayoutForMode(HoverMode.Edge)
            }
        }
        LaunchedEffect(panelInteractTick, busy, collapsing) {
            if (!collapsing && !busy) {
                delay(PANEL_IDLE_HIDE_MS)
                if (!busy) beginCollapse()
            }
        }

        val scrimAlpha by animateFloatAsState(targetValue = if (visible) 0.26f else 0f, animationSpec = tween(180), label = "scrim")
        val verticalBias = remember(barYFraction) { ((barYFraction - 0.5f) * 0.7f).coerceIn(-0.32f, 0.24f) }
        val cardAlignment = BiasAlignment(horizontalBias = if (dockedRight) 1f else -1f, verticalBias = verticalBias)

        Box(
            Modifier.fillMaxSize().background(Color.Black.copy(alpha = scrimAlpha))
                .pointerInput(Unit) { detectTapGestures { beginCollapse() } },
        ) {
            AnimatedVisibility(
                visible = visible,
                modifier = Modifier.align(cardAlignment).padding(horizontal = 10.dp, vertical = 40.dp),
                enter = slideInHorizontally(tween(200)) { fullW -> if (dockedRight) fullW else -fullW } + fadeIn(tween(160)),
                exit = slideOutHorizontally(tween(170)) { fullW -> if (dockedRight) fullW else -fullW } + fadeOut(tween(140)),
            ) {
                HoverPanel(
                    vm = vm, allRunning = allRunning, health = health, busy = busy,
                    onBusy = { busy = it }, onInteract = { panelInteractTick++ }, onCollapse = ::beginCollapse,
                )
            }
        }
    }

    @Composable
    private fun HoverPanel(
        vm: VmConfig, allRunning: List<VmConfig>, health: Health?, busy: Boolean,
        onBusy: (Boolean) -> Unit, onInteract: () -> Unit, onCollapse: () -> Unit,
    ) {
        var tab by remember { mutableStateOf(HoverTab.Info) }
        var statusMsg by remember { mutableStateOf<String?>(null) }
        val swipeDismissPx = with(LocalDensity.current) { 42.dp.toPx() }
        var outwardDrag by remember { mutableFloatStateOf(0f) }

        LaunchedEffect(tab, statusMsg, busy) { onInteract() }

        Column(
            Modifier
                .width(324.dp)
                .heightIn(max = 500.dp)
                .clip(RoundedCornerShape(Nb.R24))
                .background(Color(0xF2151922))
                .border(1.dp, Nb.Surface3, RoundedCornerShape(Nb.R24))
                .pointerInput(Unit) {
                    awaitEachGesture {
                        while (true) {
                            awaitPointerEvent(PointerEventPass.Initial)
                            onInteract()
                        }
                    }
                }
                .clickable(interactionSource = remember { MutableInteractionSource() }, indication = null) { }
                .padding(14.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp),
        ) {
            Row(
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                modifier = Modifier.fillMaxWidth().pointerInput(dockedRight) {
                    detectHorizontalDragGestures(
                        onDragStart = { outwardDrag = 0f },
                        onDragCancel = { outwardDrag = 0f },
                        onDragEnd = { outwardDrag = 0f },
                        onHorizontalDrag = { _, dragAmount ->
                            outwardDrag += dragAmount
                            val dismissed = if (dockedRight) outwardDrag > swipeDismissPx else outwardDrag < -swipeDismissPx
                            if (dismissed) {
                                outwardDrag = 0f
                                onCollapse()
                            }
                        },
                    )
                },
            ) {
                StatusDot(Nb.Accent, 8.dp)
                Text(
                    vm.name,
                    style = ui(Nb.T15, 600),
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis,
                    modifier = Modifier.weight(1f).let { m ->
                        if (allRunning.size > 1) m.clickable {
                            val idx = allRunning.indexOfFirst { it.id == vm.id }
                            selectedVmId = allRunning[(idx + 1) % allRunning.size].id
                        } else m
                    },
                )
                HeaderBadge(if (dockedRight) "›" else "‹") { onCollapse() }
            }

            Row(
                Modifier.fillMaxWidth().clip(RoundedCornerShape(Nb.RPill)).background(Nb.Surface).padding(3.dp),
                horizontalArrangement = Arrangement.spacedBy(4.dp),
            ) {
                HoverTab.entries.forEach { t ->
                    val on = tab == t
                    Box(
                        Modifier.weight(1f).height(32.dp).clip(RoundedCornerShape(Nb.RPill))
                            .background(if (on) Nb.SegmentActive else Color.Transparent)
                            .clickable { tab = t },
                        contentAlignment = Alignment.Center,
                    ) {
                        Text(t.label, style = ui(Nb.T11_5, 500, if (on) Nb.Text else Nb.Text3), maxLines = 1)
                    }
                }
            }

            statusMsg?.let { msg ->
                Text(
                    msg,
                    style = mono(Nb.T11, 400, Nb.Accent),
                    maxLines = 2,
                    overflow = TextOverflow.Ellipsis,
                    modifier = Modifier.fillMaxWidth().clip(RoundedCornerShape(10.dp)).background(Nb.Surface).padding(horizontal = 10.dp, vertical = 6.dp),
                )
            }

            when (tab) {
                HoverTab.Info -> InfoPanel(vm, health, onCollapse, onStatus = { statusMsg = it })
                HoverTab.Apps -> AppsPanel(vm, busy, onBusy = onBusy, onStatus = { statusMsg = it })
                HoverTab.Files -> FilesPanel(vm, onStatus = { statusMsg = it })
                HoverTab.Tools -> ToolsPanel(vm, busy, onBusy = onBusy, onStatus = { statusMsg = it }, onInteract = onInteract, onCollapse = onCollapse)
            }
        }
    }

    @Composable
    private fun HeaderBadge(label: String, onClick: () -> Unit) {
        Text(
            label,
            style = mono(Nb.T11, 500, Nb.Text2),
            modifier = Modifier.clip(RoundedCornerShape(Nb.RPill)).background(Nb.Surface2).clickable(onClick = onClick)
                .padding(horizontal = 10.dp, vertical = 5.dp),
        )
    }

    @Composable
    private fun InfoLine(k: String, v: String) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Text(k, style = ui(Nb.T12, 400, Nb.Text3), modifier = Modifier.weight(1f))
            Text(v, style = mono(Nb.T11_5, 400, Nb.Text), maxLines = 1, overflow = TextOverflow.Ellipsis)
        }
    }

    @Composable
    private fun InfoPanel(vm: VmConfig, health: Health?, onCollapse: () -> Unit, onStatus: (String) -> Unit) {
        val preset = Catalog.preset(vm.preset)
        val gpu = app.settings.settings.value.gpuAcceleration && Catalog.rom(vm.romId).sdk >= 33
        Column(Modifier.fillMaxWidth().verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Column(
                Modifier.fillMaxWidth().clip(RoundedCornerShape(Nb.R16)).background(Nb.Surface).padding(horizontal = 12.dp, vertical = 10.dp),
                verticalArrangement = Arrangement.spacedBy(6.dp),
            ) {
                InfoLine("系统", "${Catalog.rom(vm.romId).short} · ${preset.name}")
                InfoLine("显示", "${vm.res} @ ${preset.fps} fps")
                InfoLine("渲染", if (gpu) "gfxstream (Vulkan)" else "软件 (CPU)")
                InfoLine("CPU · 内存上限", "${preset.cores} 核 · ${preset.ramGb} GB")
                InfoLine("实时 FPS", health?.fps?.takeIf { it > 0 }?.let { "$it fps" } ?: "—")
                InfoLine("虚拟机内存", health?.let { String.format(Locale.US, "%.2f GB", it.ramBytes / 1e9) } ?: "—")
                InfoLine("主机温度", "${app.host.tempC()}°C")
                InfoLine("手机", "${app.host.deviceName} · ${app.host.socName}")
                InfoLine("引擎", "Wayondroid (GPL-3.0)")
            }
            Row(horizontalArrangement = Arrangement.spacedBy(6.dp), modifier = Modifier.fillMaxWidth()) {
                ActionChip("进入", Nb.Accent, Nb.OnAccent, Modifier.weight(1f)) {
                    startActivity(
                        Intent(this@HoverSidebarService, MainActivity::class.java)
                            .putExtra(Notifications.EXTRA_OPEN_VM, vm.id)
                            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP),
                    )
                    onCollapse()
                }
                ActionChip("主页", Nb.Surface2, Nb.Text, Modifier.weight(1f)) { app.engine.sendKey(vm.id, KeyEvent.KEYCODE_HOME) }
                ActionChip("返回", Nb.Surface2, Nb.Text, Modifier.weight(1f)) { app.engine.sendKey(vm.id, KeyEvent.KEYCODE_BACK) }
                ActionChip("停止", Nb.Surface2, Nb.Red, Modifier.weight(1f)) {
                    onStatus("正在停止 ${vm.name}…")
                    scope.launch { app.engine.stop(vm.id) }
                }
            }
            Row(horizontalArrangement = Arrangement.spacedBy(6.dp), modifier = Modifier.fillMaxWidth()) {
                ActionChip("音量 −", Nb.Surface2, Nb.Text, Modifier.weight(1f)) { key(vm.id, KeyEvent.KEYCODE_VOLUME_DOWN, onStatus) }
                ActionChip("音量 +", Nb.Surface2, Nb.Text, Modifier.weight(1f)) { key(vm.id, KeyEvent.KEYCODE_VOLUME_UP, onStatus) }
                ActionChip("电源", Nb.Surface2, Nb.Amber, Modifier.weight(1f)) { key(vm.id, KeyEvent.KEYCODE_POWER, onStatus) }
            }
        }
    }

    /** Sends one key tap to the guest (volume keys are mapped by the engine's input layer). */
    private fun key(vmId: String, keycode: Int, onStatus: (String) -> Unit) {
        val label = when (keycode) {
            KeyEvent.KEYCODE_VOLUME_UP -> "音量 +"
            KeyEvent.KEYCODE_VOLUME_DOWN -> "音量 −"
            KeyEvent.KEYCODE_POWER -> "电源"
            else -> "按键"
        }
        runCatching { app.engine.sendKey(vmId, keycode) }
            .onFailure { onStatus("$label 失败：${it.message?.take(40)}") }
    }

    @Composable
    private fun ActionChip(label: String, bg: Color, fg: Color, modifier: Modifier, onClick: () -> Unit) {
        Box(
            modifier.height(34.dp).clip(RoundedCornerShape(Nb.R12)).background(bg).clickable(onClick = onClick),
            contentAlignment = Alignment.Center,
        ) { Text(label, style = ui(Nb.T12, 600, fg)) }
    }

    @Composable
    private fun AppsPanel(vm: VmConfig, busy: Boolean, onBusy: (Boolean) -> Unit, onStatus: (String) -> Unit) {
        val scopeUi = rememberCoroutineScope()
        var query by remember { mutableStateOf("") }
        var apps by remember { mutableStateOf<List<HostApp>>(emptyList()) }
        var installedKeys by remember { mutableStateOf<Set<String>>(emptySet()) }

        LaunchedEffect(Unit) {
            if (apps.isEmpty()) apps = withContext(Dispatchers.IO) { hostApps(this@HoverSidebarService) }
        }

        Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
            SearchBox(query, "搜索手机应用…", Modifier.fillMaxWidth()) { query = it }
            val filtered = remember(apps, query) {
                if (query.isBlank()) apps else apps.filter { it.name.contains(query, true) || it.pkg.contains(query, true) }
            }
            LazyColumn(Modifier.fillMaxWidth().height(300.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                items(filtered, key = { it.pkg }) { a ->
                    val done = (vm.id + a.pkg) in installedKeys
                    Row(
                        Modifier.fillMaxWidth().clip(RoundedCornerShape(Nb.R12)).background(Nb.Surface).padding(horizontal = 10.dp, vertical = 8.dp),
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.spacedBy(10.dp),
                    ) {
                        if (a.icon != null) Image(a.icon.asImageBitmap(), null, Modifier.size(30.dp).clip(RoundedCornerShape(8.dp)))
                        else Box(Modifier.size(30.dp).clip(RoundedCornerShape(8.dp)).background(Nb.Surface3))
                        Column(Modifier.weight(1f)) {
                            Text(a.name, style = ui(Nb.T13, 500), maxLines = 1, overflow = TextOverflow.Ellipsis)
                            Text(formatSize(a.sizeBytes), style = mono(Nb.T10_5, 400, Nb.Text3))
                        }
                        HeaderBadge(if (done) "已安装" else if (busy) "…" else "安装") {
                            if (busy) return@HeaderBadge
                            onBusy(true)
                            onStatus("正在安装 ${a.name}…")
                            scopeUi.launch {
                                val res = app.engine.installApk(vm.id, a.apks)
                                onBusy(false)
                                res.onSuccess {
                                    installedKeys = installedKeys + (vm.id + a.pkg)
                                    onStatus("已安装 ${a.name}")
                                }.onFailure { onStatus("安装失败：${it.message?.take(60)}") }
                            }
                        }
                    }
                }
            }
        }
    }

    @Composable
    private fun FilesPanel(vm: VmConfig, onStatus: (String) -> Unit) {
        val scopeUi = rememberCoroutineScope()
        var files by remember { mutableStateOf<List<File>>(emptyList()) }
        var tick by remember { mutableIntStateOf(0) }
        LaunchedEffect(tick) {
            files = withContext(Dispatchers.IO) {
                SharedFolder.hostDir().listFiles()
                    ?.filter { !it.name.startsWith(".") && it.name != "logs" }
                    ?.sortedWith(compareBy<File> { !it.isDirectory }.thenBy { it.name.lowercase() })
                    .orEmpty()
            }
        }
        Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Text("共享文件夹 · /sdcard/Nestbox ↔ /sdcard/Host", style = mono(Nb.T10_5, 400, Nb.Text3), maxLines = 2)
            Row(horizontalArrangement = Arrangement.spacedBy(6.dp), verticalAlignment = Alignment.CenterVertically) {
                Text("点击文件复制到虚拟机 Download", style = mono(Nb.T10_5, 400, Nb.Text3), modifier = Modifier.weight(1f), maxLines = 1, overflow = TextOverflow.Ellipsis)
                HeaderBadge("↻") { tick++ }
            }
            LazyColumn(Modifier.fillMaxWidth().height(250.dp), verticalArrangement = Arrangement.spacedBy(5.dp)) {
                if (files.isEmpty()) item {
                    Text("共享文件夹为空", style = ui(Nb.T12, 400, Nb.Text3), modifier = Modifier.padding(8.dp))
                }
                items(files, key = { it.path }) { f ->
                    FileRow(f.name, f.isDirectory, f.length(), false) {
                        if (!f.isDirectory) {
                            onStatus("正在复制 ${f.name}…")
                            scopeUi.launch {
                                val dst = guestDownloadDir(vm.id).apply { mkdirs() }
                                val res = withContext(Dispatchers.IO) { runCatching { f.copyTo(File(dst, f.name), overwrite = true) } }
                                res.onSuccess { onStatus("已复制到 /sdcard/Download/${f.name}") }
                                    .onFailure { onStatus("复制失败：${it.message?.take(48)}") }
                            }
                        }
                    }
                }
            }
        }
    }

    /** Screenshot, clipboard sync, diagnostics and FPS toggle — the in-viewport sidebar's actions. */
    @Composable
    private fun ToolsPanel(
        vm: VmConfig, busy: Boolean, onBusy: (Boolean) -> Unit, onStatus: (String) -> Unit, onInteract: () -> Unit, onCollapse: () -> Unit,
    ) {
        val scopeUi = rememberCoroutineScope()
        var diag by remember { mutableStateOf<String?>(null) }
        var diagLoading by remember { mutableStateOf(false) }
        var shotTick by remember { mutableIntStateOf(0) }
        var shotBusy by remember { mutableStateOf(false) }

        LaunchedEffect(shotTick) {
            if (shotTick == 0) return@LaunchedEffect
            shotBusy = true
            onStatus("正在截取画面…")
            val stamp = SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(Date())
            val res = withContext(Dispatchers.IO) { captureGuestScreen(vm.id, stamp) }
            shotBusy = false
            onStatus(res.getOrElse { "截图失败：${it.message?.take(90)}" })
        }

        Column(Modifier.fillMaxWidth().verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            ToolRow("文件投放", "选择手机文件 → 客户机 /sdcard/Download", NbIcons.UploadFile, Nb.Accent, "选择") {
                startActivity(
                    Intent(this@HoverSidebarService, FileDropActivity::class.java)
                        .putExtra(FileDropActivity.EXTRA_VM_ID, vm.id)
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
                )
                onCollapse()
            }
            ToolRow("截取画面", "客户机 screencap → PNG", NbIcons.Camera, Nb.Amber, if (shotBusy) "…" else "截图") { shotTick++ }
            ToolRow("Trinity FPS HUD", if (hudEnabled) "覆盖层可见" else "覆盖层已隐藏", NbIcons.Speed, Nb.Green, if (hudEnabled) "ON" else "OFF") {
                hudEnabled = !hudEnabled
                prefs.edit().putBoolean(KEY_FPS_HUD, hudEnabled).apply()
                applyHud(vm.id)
                onInteract()
            }
            ToolRow("剪贴板同步", "主机 → 客户机 文本", NbIcons.Paste, Nb.Green, "发送") {
                scopeUi.launch {
                    val text = (getSystemService(ClipboardManager::class.java)?.primaryClip
                        ?.takeIf { it.itemCount > 0 }?.getItemAt(0)?.coerceToText(this@HoverSidebarService)?.toString()).orEmpty()
                    if (text.isBlank()) {
                        onStatus("主机剪贴板为空")
                        return@launch
                    }
                    onStatus("正在同步剪贴板…")
                    val err = withContext(Dispatchers.IO) { pushGuestClipboard(vm.id, text) }
                    onStatus(if (err == null) "剪贴板已发送（${text.length} 字）" else "剪贴板同步失败：$err")
                }
            }
            ToolRow("客户机诊断", "引擎日志与内核日志", NbIcons.Bug, Nb.Accent, if (diagLoading) "…" else "查看") {
                diagLoading = true
                onInteract()
                scopeUi.launch {
                    val text = withContext(Dispatchers.IO) {
                        buildString {
                            appendLine("== Wayondroid diagnostics ==")
                            app.engine.exec(vm.id, "getprop ro.build.version.release; getprop ro.build.version.sdk; uptime")
                                .onSuccess { appendLine(it.trim()) }.onFailure { appendLine("shell: ${it.message}") }
                            appendLine()
                            appendLine("== Engine logs ==")
                            appendLine(engineLogs(vm.id))
                            appendLine()
                            appendLine("== Guest kernel log (tail) ==")
                            appendLine(kmsgTail(vm.id))
                        }
                    }
                    diagLoading = false
                    diag = text
                }
            }
            ToolRow("客户机主屏幕", "返回客户机桌面", NbIcons.Home, Nb.Text2, "主页") {
                app.engine.sendKey(vm.id, KeyEvent.KEYCODE_HOME)
            }
            ToolRow("控制台", "回到 NestBox 主界面", NbIcons.Back, Nb.Red, "返回") {
                onCollapse()
                startActivity(
                    Intent(this@HoverSidebarService, MainActivity::class.java)
                        .putExtra(Notifications.EXTRA_OPEN_VM, vm.id)
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP or Intent.FLAG_ACTIVITY_CLEAR_TOP),
                )
            }
        }
        diag?.let { text ->
            SelectionContainer {
                Text(
                    text, style = mono(Nb.T10_5, 400, Nb.Text2), maxLines = 18,
                    modifier = Modifier.fillMaxWidth().clip(RoundedCornerShape(Nb.R12)).background(Nb.Surface)
                        .padding(10.dp).verticalScroll(rememberScrollState()),
                )
            }
            Row(horizontalArrangement = Arrangement.spacedBy(6.dp), modifier = Modifier.fillMaxWidth()) {
                ActionChip("复制", Nb.Accent, Nb.OnAccent, Modifier.weight(1f)) {
                    getSystemService(ClipboardManager::class.java)?.setPrimaryClip(ClipData.newPlainText("nestbox-diag", text))
                    onStatus("已复制诊断信息")
                }
                ActionChip("关闭", Nb.Surface2, Nb.Text, Modifier.weight(1f)) { diag = null }
            }
        }
    }

    private fun engineLogs(vmId: String): String {
        val dir = File(filesDir, "vms/$vmId/guest/rootless/logs")
        return dir.listFiles().orEmpty().filter { it.isFile && it.length() > 0 }.joinToString("\n\n") { f ->
            "== ${f.name} ==\n" + runCatching { f.readLines().takeLast(60).joinToString("\n") }.getOrDefault("")
        }
    }

    private fun kmsgTail(vmId: String, lines: Int = 120): String {
        val f = File(filesDir, "vms/$vmId/guest/rootless/rootfs/dev/kmsg")
        return runCatching {
            val len = f.length()
            f.inputStream().use { i ->
                if (len > 64_000) i.skip(len - 64_000)
                i.bufferedReader().readLines().takeLast(lines).joinToString("\n")
            }
        }.getOrDefault("")
    }

    /**
     * Captures the guest display with its own screencap and copies the PNG into
     * /sdcard/Nestbox/screenshots. The guest's /data is a folder of this app, so no root is needed
     * to read the result back.
     */
    private suspend fun captureGuestScreen(vmId: String, stamp: String): Result<String> = runCatching {
        val name = "vm-$vmId-$stamp.png"
        val ext = File(android.os.Environment.getExternalStorageDirectory(), "Nestbox/screenshots")
        val dst = if (ext.mkdirs() || ext.isDirectory) File(ext, name) else File(filesDir, "screenshots/$name").apply { parentFile?.mkdirs() }
        // Prefer the live SurfaceView the RunScreen attached: PixelCopy is what the in-view sidebar uses.
        val view = ScreenGrab.liveView()
        if (view != null) {
            val bmp = withContext(Dispatchers.Main) { suspendCancellableCoroutine<Bitmap?> { c ->
                ScreenGrab.capture(view) { b -> if (c.isActive) c.resume(b) }
            } }
            if (bmp != null) {
                val ok = withContext(Dispatchers.IO) {
                    runCatching {
                        dst.outputStream().use { bmp.compress(Bitmap.CompressFormat.PNG, 100, it) }
                        bmp.recycle()
                        dst.isFile && dst.length() > 1024
                    }.getOrDefault(false)
                }
                if (ok) return@runCatching dst.absolutePath
            }
        }
        // No visible SurfaceView (app in the background): ask the guest's own screencap instead.
        val tmp = "nestbox-shot-$stamp.png"
        val guest = "/data/local/tmp/$tmp"
        var r = app.engine.exec(vmId, "screencap -p $guest; echo rc=$?; ls -l $guest 2>&1")
        val src = File(filesDir, "vms/$vmId/guest/rootless/data/local/tmp/$tmp")
        if (!src.isFile || src.length() < 1024) {
            r = app.engine.exec(vmId, "nb-runas 2000 screencap -p $guest; echo rc=$?; ls -l $guest 2>&1")
        }
        if (!src.isFile || src.length() < 1024) {
            throw IOException("未生成图片 (${r.getOrNull()?.trim()?.take(200) ?: r.exceptionOrNull()?.message})")
        }
        val ok = runCatching {
            src.copyTo(dst, overwrite = true)
            runCatching { src.delete() }
            dst.isFile && dst.length() >= 1024
        }.getOrDefault(false)
        if (!ok) throw IOException("保存到 ${dst.absolutePath} 失败")
        dst.absolutePath
    }

    /**
     * Pushes the host clipboard text into the guest: a tiny Java helper (assets/nestbox-clip.jar)
     * runs under app_process and calls the guest's IClipboard service as the shell package.
     */
    private suspend fun pushGuestClipboard(vmId: String, text: String): String? = runCatching {
        val tmp = File(filesDir, "vms/$vmId/guest/rootless/data/local/tmp").apply { mkdirs() }
        val jar = File(tmp, "nestbox-clip.jar")
        assets.open("nestbox-clip.jar").use { i -> jar.outputStream().use { o -> i.copyTo(o) } }
        File(tmp, "nestbox-clip.txt").writeText(text)
        val cmd = "CLASSPATH=$tmp/nestbox-clip.jar app_process /system/bin app.nestbox.clip.NestboxClip $tmp/nestbox-clip.txt"
        val g = "/data/local/tmp"
        val out = app.engine.exec(vmId, "CLASSPATH=$g/nestbox-clip.jar app_process /system/bin app.nestbox.clip.NestboxClip $g/nestbox-clip.txt")
        val err = out.exceptionOrNull()?.message
        val textOut = out.getOrNull().orEmpty()
        if ("ok" in textOut) null else (err ?: textOut.lineSequence().lastOrNull { it.isNotBlank() } ?: "剪贴板服务未响应").take(120)
    }.getOrElse { it.message?.take(80) ?: "剪贴板同步失败" }

    @Composable
    private fun ToolRow(title: String, subtitle: String, icon: ImageVector, accent: Color, trailing: String, onClick: () -> Unit) {
        Row(
            Modifier.fillMaxWidth().clip(RoundedCornerShape(Nb.R12)).background(Nb.Surface).clickable(onClick = onClick)
                .padding(horizontal = 10.dp, vertical = 8.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(10.dp),
        ) {
            Box(
                Modifier.size(32.dp).clip(RoundedCornerShape(50)).background(accent.copy(alpha = 0.18f)),
                contentAlignment = Alignment.Center,
            ) { NbIcon(icon, 17.dp, accent) }
            Column(Modifier.weight(1f)) {
                Text(title, style = ui(Nb.T12_5, 500), maxLines = 1, overflow = TextOverflow.Ellipsis)
                Text(subtitle, style = ui(Nb.T10_5, 400, Nb.Text3), maxLines = 1, overflow = TextOverflow.Ellipsis)
            }
            Text(trailing, style = mono(Nb.T10_5, 500, Nb.Accent))
        }
    }

    @Composable
    private fun FileRow(name: String, isDir: Boolean, sizeBytes: Long, busy: Boolean, onClick: () -> Unit) {
        Row(
            Modifier.fillMaxWidth().clip(RoundedCornerShape(Nb.R12)).background(Nb.Surface).clickable(onClick = onClick)
                .padding(horizontal = 10.dp, vertical = 8.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(8.dp),
        ) {
            NbIcon(if (isDir) NbIcons.Zip else NbIcons.Text, 18.dp, if (isDir) Nb.Accent else Nb.Text3)
            Column(Modifier.weight(1f)) {
                Text(name, style = ui(Nb.T12_5, 500), maxLines = 1, overflow = TextOverflow.Ellipsis)
                Text(if (isDir) "文件夹" else formatSize(sizeBytes), style = mono(Nb.T10_5, 400, Nb.Text3))
            }
            Text(if (isDir) "—" else if (busy) "…" else "复制", style = mono(Nb.T11, 500, if (isDir) Nb.Text3 else Nb.Accent))
        }
    }

    @Composable
    private fun SearchBox(value: String, hint: String, modifier: Modifier, onChange: (String) -> Unit) {
        BasicTextField(
            value = value,
            onValueChange = {
                panelInteractTick++
                onChange(it)
            },
            singleLine = true,
            textStyle = ui(Nb.T13, 400, Nb.Text),
            cursorBrush = SolidColor(Nb.Accent),
            modifier = modifier,
            decorationBox = { inner ->
                Box(
                    Modifier.fillMaxWidth().height(34.dp).clip(RoundedCornerShape(Nb.R12)).background(Nb.Surface).padding(horizontal = 10.dp),
                    contentAlignment = Alignment.CenterStart,
                ) {
                    if (value.isEmpty()) Text(hint, style = ui(Nb.T12_5, 400, Nb.Text3))
                    inner()
                }
            },
        )
    }

    private fun formatSize(bytes: Long): String = when {
        bytes >= 1_000_000_000 -> String.format(Locale.US, "%.1f GB", bytes / 1e9)
        bytes >= 1_000_000 -> String.format(Locale.US, "%.1f MB", bytes / 1e6)
        else -> "${(bytes + 999) / 1000} KB"
    }

    /** The guest's /sdcard/Download is this folder of the app's own data (no storage permission needed). */
    private fun guestDownloadDir(vmId: String): File =
        File(filesDir, "vms/$vmId/guest/rootless/data/media/0/Download")

    companion object {
        private const val NOTIFICATION_ID = 997
        private const val EXTRA_VM_NAME = "vmName"
        private const val PREF_NAME = "hover_sidebar"
        private const val KEY_DOCKED_RIGHT = "docked_right"
        private const val KEY_BAR_Y_FRAC = "bar_y_fraction"
        private const val KEY_FPS_HUD = "fps_hud"
        private const val DEFAULT_Y_FRACTION = 0.34f
        private const val MIN_Y_FRAC = 0.04f
        private const val MAX_Y_FRAC = 0.96f
        private const val EDGE_HIT_W_DP = 28
        private const val EDGE_HIT_H_DP = 92
        private const val EDGE_DIM_DELAY_MS = 2200L
        private const val PANEL_IDLE_HIDE_MS = 10000L

        /** Starts/updates or stops the floating sidebar according to running machines and the setting. */
        fun sync(context: Context, enabled: Boolean, runningVmName: String?) {
            val intent = Intent(context, HoverSidebarService::class.java)
            if (enabled && runningVmName != null && Settings.canDrawOverlays(context)) {
                intent.putExtra(EXTRA_VM_NAME, runningVmName)
                runCatching { context.startForegroundService(intent) }
            } else {
                runCatching { context.stopService(intent) }
            }
        }
    }
}
