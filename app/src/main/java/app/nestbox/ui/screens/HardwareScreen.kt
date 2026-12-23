package app.nestbox.ui.screens

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.systemBarsPadding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.ModalBottomSheet
import androidx.compose.material3.Slider
import androidx.compose.material3.SliderDefaults
import androidx.compose.material3.Switch
import androidx.compose.material3.SwitchDefaults
import androidx.compose.material3.Text
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.ChevronRight
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.navigation.NavHostController
import app.nestbox.R
import app.nestbox.ui.AppViewModel
import app.nestbox.ui.components.IconBtn
import app.nestbox.ui.components.Divider
import app.nestbox.ui.components.NbIcon
import app.nestbox.ui.components.NbIcons
import app.nestbox.ui.theme.Nb
import app.nestbox.ui.theme.mono
import app.nestbox.ui.theme.ui
import app.nestbox.vm.HardwareProfile

/** A hardware capability that can be mapped to the phone, simulated, or turned off. */
data class HwCap(
    val key: String,
    val icon: ImageVector,
    val title: String,
    val modes: List<String>,
    val current: (HardwareProfile) -> String,
    val set: (HardwareProfile, String) -> HardwareProfile,
    val descRes: Int,
    val hintHostRes: Int,
    val hintSimRes: Int,
)

private val HINT_OFF = R.string.hw_hint_off

/** The nine capabilities and how each mode maps onto [HardwareProfile]. */
@Composable
fun hwCaps(): List<HwCap> = listOf(
    HwCap(
        "camera", NbIcons.Camera, stringResource(R.string.hw_camera), listOf("host", "simulated", "off"),
        current = { it.modeOf("camera") },
        set = { h, m -> h.withMode("camera", m) },
        R.string.hw_camera_desc, R.string.hw_camera_hint_host, R.string.hw_camera_hint_sim,
    ),
    HwCap(
        "mic", NbIcons.Mic, stringResource(R.string.hw_mic), listOf("host", "simulated", "off"),
        current = { it.modeOf("mic") }, set = { h, m -> h.withMode("mic", m) },
        R.string.hw_mic_desc, R.string.hw_mic_hint_host, R.string.hw_mic_hint_sim,
    ),
    HwCap(
        "gps", NbIcons.Pin, stringResource(R.string.hw_gps), listOf("host", "simulated", "off"),
        current = { it.modeOf("gps") },
        set = { h, m -> h.withMode("gps", m) },
        R.string.hw_gps_desc, R.string.hw_gps_hint_host, R.string.hw_gps_hint_sim,
    ),
    HwCap(
        "wifi", NbIcons.Wifi, stringResource(R.string.hw_wifi), listOf("host", "simulated", "off"),
        current = { it.modeOf("wifi") },
        set = { h, m -> h.withMode("wifi", m) },
        R.string.hw_wifi_desc, R.string.hw_wifi_hint_host, R.string.hw_wifi_hint_sim,
    ),
    HwCap(
        "bluetooth", NbIcons.Bluetooth, stringResource(R.string.hw_bluetooth), listOf("host", "simulated", "off"),
        current = { it.modeOf("bluetooth") }, set = { h, m -> h.withMode("bluetooth", m) },
        R.string.hw_bluetooth_desc, R.string.hw_bluetooth_hint_host, R.string.hw_bluetooth_hint_sim,
    ),
    HwCap(
        "cell", NbIcons.SignalCellular, stringResource(R.string.hw_cell), listOf("host", "simulated", "off"),
        current = { it.modeOf("cell") },
        set = { h, m -> h.withMode("cell", m) },
        R.string.hw_cell_desc, R.string.hw_cell_hint_host, R.string.hw_cell_hint_sim,
    ),
    HwCap(
        "sensors", NbIcons.Sensors, stringResource(R.string.hw_sensors), listOf("host", "simulated", "off"),
        current = { it.modeOf("sensors") }, set = { h, m -> h.withMode("sensors", m) },
        R.string.hw_sensors_desc, R.string.hw_sensors_hint_host, R.string.hw_sensors_hint_sim,
    ),
    HwCap(
        "vibrate", NbIcons.Vibration, stringResource(R.string.hw_vibrate), listOf("host", "simulated", "off"),
        current = { it.modeOf("vibrate") }, set = { h, m -> h.withMode("vibrate", m) },
        R.string.hw_vibrate_desc, R.string.hw_vibrate_hint_host, R.string.hw_vibrate_hint_sim,
    ),
    HwCap(
        "battery", NbIcons.Battery, stringResource(R.string.hw_battery), listOf("host", "simulated", "off"),
        current = { it.modeOf("battery") }, set = { h, m -> h.withMode("battery", m) },
        R.string.hw_battery_desc, R.string.hw_battery_hint_host, R.string.hw_battery_hint_sim,
    ),
)

@Composable
fun modeLabel(mode: String): String = when (mode) {
    "host" -> stringResource(R.string.hw_mode_host)
    "simulated" -> stringResource(R.string.hw_mode_sim)
    else -> stringResource(R.string.hw_mode_off)
}

@Composable
fun modeLabelColor(mode: String): Color = when (mode) {
    "host" -> Nb.Green
    "simulated" -> Nb.Accent
    else -> Nb.Text3
}

/** Device mapping screen: scope, counts, default restore and the nine capability cards. */
@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun HardwareScreen(vm: AppViewModel, nav: NavHostController, id: String) {
    val vms by vm.vms.collectAsStateWithLifecycle()
    val hw by vm.hwDraft.collectAsStateWithLifecycle()
    val v = vms.firstOrNull { it.id == id } ?: return
    var editing by remember { mutableStateOf<HwCap?>(null) }
    val caps = hwCaps()
    val hostCount = caps.count { it.current(hw) == "host" }
    val simCount = caps.count { it.current(hw) == "simulated" }
    val offCount = caps.count { it.current(hw) == "off" }

    Column(
        Modifier.fillMaxSize().systemBarsPadding().verticalScroll(rememberScrollState())
            .padding(start = 16.dp, end = 16.dp, top = 8.dp, bottom = 24.dp),
        verticalArrangement = Arrangement.spacedBy(14.dp),
    ) {
        // Header: back, title and the machine this mapping belongs to.
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(4.dp)) {
            IconBtn(NbIcons.Back) { nav.popBackStack() }
            Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(2.dp)) {
                Text(stringResource(R.string.hw_title), style = ui(Nb.T16, 600))
                Text(v.name, style = ui(Nb.T12, 400, Nb.Text3))
            }
        }
        // Scope: which machine this affects, what each mode means, how many of each are chosen.
        Column(
            Modifier.fillMaxWidth().clip(RoundedCornerShape(Nb.R24)).background(Nb.Surface).padding(16.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp),
        ) {
            Text(stringResource(R.string.hw_scope_title), style = ui(Nb.T16, 600))
            Text(
                stringResource(R.string.hw_scope_body, v.name),
                style = ui(Nb.T13, 400, Nb.Text2).copy(lineHeight = Nb.T13 * 1.5),
            )
            Text(
                stringResource(R.string.hw_scope_modes),
                style = ui(Nb.T13, 400, Nb.Text2).copy(lineHeight = Nb.T13 * 1.5),
            )
            Row(horizontalArrangement = Arrangement.spacedBy(4.dp), verticalAlignment = Alignment.CenterVertically) {
                CountPill("host", hostCount)
                CountPill("simulated", simCount)
                CountPill("off", offCount)
            }
            Row(
                Modifier.fillMaxWidth().height(46.dp).clip(RoundedCornerShape(Nb.RPill))
                    .border(1.dp, Nb.Outline, RoundedCornerShape(Nb.RPill))
                    .clickable { vm.resetHardware(id) },
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(8.dp, Alignment.CenterHorizontally),
            ) {
                NbIcon(NbIcons.RestartAlt, 18.dp, Nb.Text2)
                Text(stringResource(R.string.hw_reset_default), style = ui(Nb.T14, 500, Nb.Text2))
            }
        }
        Text(
            stringResource(R.string.hw_section_cards),
            style = ui(Nb.T13, 400, Nb.Text2),
            modifier = Modifier.padding(horizontal = 4.dp),
        )
        // 3 × 3 capability cards
        for (row in caps.chunked(3)) {
            Row(horizontalArrangement = Arrangement.spacedBy(10.dp), modifier = Modifier.fillMaxWidth()) {
                row.forEach { cap ->
                    HwCard(cap, hw, Modifier.weight(1f)) { editing = cap }
                }
                repeat(3 - row.size) { Spacer(Modifier.weight(1f)) }
            }
        }
        Row(
            Modifier.fillMaxWidth().clip(RoundedCornerShape(Nb.R16))
                .background(Nb.AccentContainer.copy(alpha = 0.55f)).padding(horizontal = 12.dp, vertical = 11.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(8.dp),
        ) {
            NbIcon(NbIcons.Warning, 16.dp, Nb.Accent)
            Text(stringResource(R.string.hw_perm_hint), style = ui(Nb.T12, 400, Nb.Accent))
        }
    }

    editing?.let { cap ->
        HwModeSheet(vm, id, cap, hw) { editing = null }
    }
}

/** One of the three mode counters in the scope card. */
@Composable
private fun CountPill(mode: String, count: Int) {
    val color = modeLabelColor(mode)
    Row(
        Modifier.clip(RoundedCornerShape(Nb.RPill))
            .background(if (mode == "host") Nb.Green.copy(alpha = 0.14f) else Color.Transparent)
            .padding(horizontal = 10.dp, vertical = 5.dp),
        verticalAlignment = Alignment.CenterVertically,
        horizontalArrangement = Arrangement.spacedBy(4.dp),
    ) {
        Text(modeLabel(mode), style = ui(Nb.T12_5, 500, color))
        Text(count.toString(), style = ui(Nb.T12_5, 600, color))
    }
}

@Composable
private fun HwCard(cap: HwCap, hw: HardwareProfile, modifier: Modifier, onClick: () -> Unit) {
    val mode = cap.current(hw)
    val color = modeLabelColor(mode)
    val shape = RoundedCornerShape(Nb.R16)
    Box(modifier.clip(shape).background(Nb.Surface).border(1.dp, if (mode == "off") Nb.Outline else color.copy(alpha = 0.55f), shape).clickable(onClick = onClick)) {
        Column(
            Modifier.padding(horizontal = 10.dp, vertical = 12.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp),
        ) {
            Box(
                Modifier.size(40.dp).clip(RoundedCornerShape(Nb.R12)).background(color.copy(alpha = 0.14f)),
                contentAlignment = Alignment.Center,
            ) { NbIcon(cap.icon, 22.dp, color) }
            Text(cap.title, style = ui(Nb.T13, 600), maxLines = 1, textAlign = TextAlign.Start, modifier = Modifier.fillMaxWidth())
            Text(modeLabel(mode), style = ui(Nb.T11, 400, color), maxLines = 1, modifier = Modifier.fillMaxWidth())
        }
        // The folded corner marks a capability mapped to the real host or to simulated data.
        if (mode != "off") {
            Canvas(Modifier.align(Alignment.TopEnd).size(16.dp)) {
                val p = Path().apply {
                    moveTo(size.width, 0f)
                    lineTo(0f, 0f)
                    lineTo(size.width, size.height)
                    close()
                }
                drawPath(p, color)
            }
        }
    }
}

/** Bottom sheet for one capability: description, three-way mode selector and the virtual data editor. */
@OptIn(ExperimentalMaterial3Api::class)
@Composable
private fun HwModeSheet(vm: AppViewModel, id: String, cap: HwCap, hw: HardwareProfile, onClose: () -> Unit) {
    var pending by remember(cap.key) { mutableStateOf(cap.current(hw)) }
    var draft by remember(cap.key) { mutableStateOf(hw) }
    val keepToast = stringResource(R.string.hw_perm_keep)
    ModalBottomSheet(
        onDismissRequest = onClose,
        containerColor = Nb.Surface,
        contentColor = Nb.Text,
        shape = RoundedCornerShape(topStart = Nb.R24, topEnd = Nb.R24),
        dragHandle = { Box(Modifier.padding(top = 10.dp, bottom = 2.dp).size(width = 36.dp, height = 4.dp).clip(RoundedCornerShape(Nb.RPill)).background(Nb.Outline)) },
    ) {
        Column(
            Modifier.fillMaxWidth().heightIn(max = 620.dp).verticalScroll(rememberScrollState())
                .padding(start = 20.dp, end = 20.dp, bottom = 20.dp),
            verticalArrangement = Arrangement.spacedBy(14.dp),
        ) {
            Text(cap.title, style = ui(Nb.T24, 600))
            Text(
                stringResource(cap.descRes),
                style = ui(Nb.T13, 400, Nb.Text2).copy(lineHeight = Nb.T13 * 1.5),
            )
            // Three equal segments: host / simulated / off.
            Row(
                Modifier.fillMaxWidth().clip(RoundedCornerShape(Nb.R16)).background(Nb.Surface2).padding(4.dp),
                horizontalArrangement = Arrangement.spacedBy(2.dp),
            ) {
                cap.modes.forEach { mode ->
                    val selected = mode == pending
                    val bg = if (selected) modeLabelColor(mode) else Color.Transparent
                    val fg = if (!selected) Nb.Text2 else if (mode == "host") Nb.Bg else Nb.OnAccent
                    Box(
                        Modifier.weight(1f).height(46.dp).clip(RoundedCornerShape(Nb.R12)).background(bg)
                            .clickable { pending = mode },
                        contentAlignment = Alignment.Center,
                    ) { Text(modeLabel(mode), style = ui(Nb.T14, if (selected) 600 else 400, fg)) }
                }
            }
            // What this mode does, or the virtual data that mode uses.
            if (pending == "simulated") {
                when (cap.key) {
                    "gps" -> GpsFields(draft) { change -> draft = change(draft) }
                    "wifi" -> VirtualTextFields(
                        stringResource(R.string.hw_wifi_virtual_label),
                        draft.wifiVirtualText,
                        stringResource(R.string.hw_wifi_virtual_hint),
                    ) { draft = draft.copy(wifiVirtualText = it) }
                    "bluetooth" -> VirtualTextFields(
                        stringResource(R.string.hw_bt_virtual_label),
                        draft.bluetoothVirtualText,
                        stringResource(R.string.hw_bt_virtual_hint),
                    ) { draft = draft.copy(bluetoothVirtualText = it) }
                    "cell" -> VirtualTextFields(
                        stringResource(R.string.hw_cell_virtual_label),
                        draft.cellVirtualText,
                        stringResource(R.string.hw_cell_virtual_hint),
                    ) { draft = draft.copy(cellVirtualText = it) }
                    "battery" -> BatteryFields(draft) { change -> draft = change(draft) }
                    else -> HintBox(stringResource(R.string.hw_sim_hint), modeLabelColor("simulated"))
                }
            } else {
                HintBox(
                    stringResource(if (pending == "host") cap.hintHostRes else HINT_OFF),
                    modeLabelColor(pending),
                )
            }
            // Done: apply this capability's mode. Without its host permission the old mode is kept.
            Box(
                Modifier.fillMaxWidth().height(52.dp).clip(RoundedCornerShape(Nb.RPill)).background(Nb.Green)
                    .clickable {
                        onClose()
                        if (!vm.ensureHardwarePermission(cap.key, pending)) {
                            vm.showToast(keepToast)
                            return@clickable
                        }
                        vm.hwDraft.value = cap.set(draft, pending)
                        vm.applyHardware(id)
                    },
                contentAlignment = Alignment.Center,
            ) { Text(stringResource(R.string.hw_done), style = ui(Nb.T16, 600, Nb.Bg)) }
        }
    }
}

@Composable
private fun HintBox(text: String, color: Color) {
    Row(
        Modifier.fillMaxWidth().clip(RoundedCornerShape(Nb.R16))
            .background(color.copy(alpha = 0.12f)).padding(horizontal = 12.dp, vertical = 11.dp),
        verticalAlignment = Alignment.CenterVertically,
        horizontalArrangement = Arrangement.spacedBy(8.dp),
    ) {
        NbIcon(NbIcons.Warning, 16.dp, color)
        Text(text, style = ui(Nb.T12, 400, color).copy(lineHeight = Nb.T12 * 1.45), modifier = Modifier.weight(1f))
    }
}

@Composable
private fun HwField(
    label: String,
    value: String,
    onChange: (String) -> Unit,
    singleLine: Boolean = true,
    keyboard: KeyboardType = KeyboardType.Text,
) {
    Column(verticalArrangement = Arrangement.spacedBy(5.dp)) {
        Text(label, style = ui(Nb.T12, 400, Nb.Text3))
        BasicTextField(
            value = value,
            onValueChange = onChange,
            singleLine = singleLine,
            textStyle = ui(Nb.T14, 400, Nb.Text).copy(lineHeight = Nb.T14 * 1.45),
            cursorBrush = SolidColor(Nb.Green),
            keyboardOptions = KeyboardOptions(keyboardType = if (singleLine) keyboard else KeyboardType.Text),
            modifier = Modifier.fillMaxWidth().heightIn(min = if (singleLine) 48.dp else 120.dp)
                .clip(RoundedCornerShape(Nb.R12)).background(Nb.Surface2)
                .padding(horizontal = 12.dp, vertical = 10.dp),
        )
    }
}

@Composable
private fun VirtualTextFields(label: String, value: String, hint: String, onChange: (String) -> Unit) {
    HwField(label, value, onChange, singleLine = false)
    Text(hint, style = ui(Nb.T11_5, 400, Nb.Text3).copy(lineHeight = Nb.T11_5 * 1.5))
}

/** Virtual GPS fix: valid values are written to the draft at once and apply from the next start. */
@Composable
private fun GpsFields(hw: HardwareProfile, onChange: ((HardwareProfile) -> HardwareProfile) -> Unit) {
    var lat by remember { mutableStateOf(hw.gpsLat.toString()) }
    var lng by remember { mutableStateOf(hw.gpsLng.toString()) }
    var alt by remember { mutableStateOf(hw.gpsAlt.toString()) }
    var acc by remember { mutableStateOf(hw.gpsAccuracy.toString()) }
    Text(stringResource(R.string.hw_gps_virtual_title), style = ui(Nb.T14, 500))
    Text(stringResource(R.string.hw_gps_virtual_sub), style = ui(Nb.T12, 400, Nb.Text3))
    HwField(stringResource(R.string.hw_gps_lat), lat, {
        lat = it
        it.toDoubleOrNull()?.takeIf { v -> v in -90.0..90.0 }?.let { v -> onChange { it.copy(gpsLat = v) } }
    }, keyboard = KeyboardType.Decimal)
    HwField(stringResource(R.string.hw_gps_lng), lng, {
        lng = it
        it.toDoubleOrNull()?.takeIf { v -> v in -180.0..180.0 }?.let { v -> onChange { it.copy(gpsLng = v) } }
    }, keyboard = KeyboardType.Decimal)
    HwField(stringResource(R.string.hw_gps_alt), alt, {
        alt = it
        it.toDoubleOrNull()?.takeIf { v -> v in -1000.0..10000.0 }?.let { v -> onChange { it.copy(gpsAlt = v) } }
    }, keyboard = KeyboardType.Decimal)
    HwField(stringResource(R.string.hw_gps_acc), acc, {
        acc = it
        it.toFloatOrNull()?.takeIf { v -> v in 1f..500f }?.let { v -> onChange { it.copy(gpsAccuracy = v) } }
    }, keyboard = KeyboardType.Decimal)
}

/** Virtual battery: level slider and charging switch. */
@Composable
private fun BatteryFields(hw: HardwareProfile, onChange: ((HardwareProfile) -> HardwareProfile) -> Unit) {
    Text(stringResource(R.string.hw_battery_virtual_level), style = ui(Nb.T14, 500))
    Text("${hw.batteryLevel}%", style = ui(Nb.T13, 400, Nb.Text2))
    Slider(
        value = hw.batteryLevel.toFloat(),
        onValueChange = { onChange { h -> h.copy(batteryLevel = it.toInt().coerceIn(1, 100)) } },
        valueRange = 1f..100f,
        colors = SliderDefaults.colors(thumbColor = Nb.Green, activeTrackColor = Nb.Green, inactiveTrackColor = Nb.Surface3),
    )
    Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
        Text(stringResource(R.string.hw_battery_virtual_charge), style = ui(Nb.T14, 500), modifier = Modifier.weight(1f))
        Switch(
            checked = hw.batteryCharging,
            onCheckedChange = { onChange { h -> h.copy(batteryCharging = it) } },
            colors = SwitchDefaults.colors(checkedThumbColor = Nb.Bg, checkedTrackColor = Nb.Green, uncheckedThumbColor = Nb.Text3, uncheckedTrackColor = Nb.Surface3),
        )
    }
}
/** The device mapping card on the machine's configuration page: current modes plus the entry to edit them. */
@OptIn(ExperimentalLayoutApi::class)
@Composable
fun DeviceMappingSummary(hw: HardwareProfile, onClick: () -> Unit) {
    val caps = hwCaps()
    // Same order as the reference card: network first, then capture, location, and the rest.
    val order = listOf("wifi", "bluetooth", "camera", "mic", "gps", "cell", "vibrate", "sensors", "battery")
    val ordered = order.mapNotNull { k -> caps.firstOrNull { it.key == k } }
    Column(
        Modifier.fillMaxWidth().clip(RoundedCornerShape(Nb.R24)).background(Nb.Surface)
            .padding(start = 16.dp, end = 16.dp, top = 16.dp, bottom = 2.dp),
        verticalArrangement = Arrangement.spacedBy(8.dp),
    ) {
        Text(stringResource(R.string.hw_title), style = ui(Nb.T16, 600))
        Text(stringResource(R.string.hw_summary_sub), style = ui(Nb.T12, 400, Nb.Text3))
        FlowRow(
            horizontalArrangement = Arrangement.spacedBy(8.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp),
            modifier = Modifier.padding(top = 2.dp, bottom = 6.dp),
        ) {
            ordered.forEach { cap ->
                val mode = cap.current(hw)
                val color = modeLabelColor(mode)
                Row(
                    Modifier.clip(RoundedCornerShape(Nb.RPill)).background(Nb.Surface2)
                        .padding(horizontal = 10.dp, vertical = 6.dp),
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(5.dp),
                ) {
                    NbIcon(cap.icon, 14.dp, color)
                    Text("${cap.title} · ${modeLabel(mode)}", style = ui(Nb.T11_5, 400, Nb.Text2))
                }
            }
        }
        Divider()
        Row(
            Modifier.fillMaxWidth().clickable(onClick = onClick).padding(vertical = 12.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(12.dp),
        ) {
            Box(
                Modifier.size(36.dp).clip(RoundedCornerShape(Nb.R12)).background(Nb.Surface2),
                contentAlignment = Alignment.Center,
            ) { NbIcon(NbIcons.Tune, 18.dp, Nb.Text2) }
            Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(2.dp)) {
                Text(stringResource(R.string.hw_summary_config), style = ui(Nb.T14, 500))
                Text(
                    stringResource(R.string.hw_summary_config_sub),
                    style = ui(Nb.T11_5, 400, Nb.Text3).copy(lineHeight = Nb.T11_5 * 1.4),
                )
            }
            NbIcon(Icons.Rounded.ChevronRight, 20.dp, Nb.Text3)
        }
    }
}
