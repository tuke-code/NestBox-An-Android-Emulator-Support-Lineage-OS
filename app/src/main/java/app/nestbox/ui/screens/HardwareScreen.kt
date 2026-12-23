package app.nestbox.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.systemBarsPadding
import androidx.compose.foundation.layout.widthIn
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.window.Dialog
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.navigation.NavHostController
import app.nestbox.R
import app.nestbox.ui.AppViewModel
import app.nestbox.ui.components.BackBar
import app.nestbox.ui.components.ChoiceChip
import app.nestbox.ui.components.NbIcon
import app.nestbox.ui.components.NbIcons
import app.nestbox.ui.components.PrimaryButton
import app.nestbox.ui.theme.Nb
import app.nestbox.ui.theme.mono
import app.nestbox.ui.theme.ui
import app.nestbox.vm.HardwareProfile

/** A hardware capability that can be mapped to the phone, simulated, or turned off. */
private data class HwCap(
    val key: String,
    val icon: ImageVector,
    val title: String,
    val modes: List<String>,
    val current: (HardwareProfile) -> String,
    val set: (HardwareProfile, String) -> HardwareProfile,
    val detail: (HardwareProfile) -> String = { "" },
)

/** Device mapping screen: nine capabilities, each switchable between host / simulated / off. */
@Composable
fun HardwareScreen(vm: AppViewModel, nav: NavHostController, id: String) {
    val vms by vm.vms.collectAsStateWithLifecycle()
    val hw by vm.hwDraft.collectAsStateWithLifecycle()
    vms.firstOrNull { it.id == id } ?: return
    val edit = { change: (HardwareProfile) -> HardwareProfile -> vm.hwDraft.value = change(vm.hwDraft.value) }
    var editing by remember { mutableStateOf<HwCap?>(null) }

    val caps = listOf(
        HwCap(
            "camera", NbIcons.Camera, stringResource(R.string.hw_camera), listOf("host", "simulated", "off"),
            current = { if (it.cameraMode == "off") "off" else if (it.cameraMode == "simulated" || it.cameraMode == "stream") "simulated" else "host" },
            set = { h, m -> h.copy(cameraMode = when (m) { "host" -> "host_both"; "simulated" -> "simulated"; else -> "off" }) },
        ),
        HwCap(
            "mic", NbIcons.Mic, stringResource(R.string.hw_mic), listOf("host", "off"),
            current = { it.micMode }, set = { h, m -> h.copy(micMode = m) },
        ),
        HwCap(
            "gps", NbIcons.Pin, stringResource(R.string.hw_gps), listOf("host", "simulated", "off"),
            current = { if (it.locationMode == "off") "off" else if (it.locationMode == "spoof") "simulated" else "host" },
            set = { h, m -> h.copy(locationMode = when (m) { "host" -> "host_gps"; "simulated" -> "spoof"; else -> "off" }) },
        ),
        HwCap(
            "wifi", NbIcons.Wifi, stringResource(R.string.hw_wifi), listOf("host", "simulated", "off"),
            current = { if (it.wifiMode == "host_mirror") "host" else it.wifiMode },
            set = { h, m -> h.copy(wifiMode = if (m == "host") "host_mirror" else m, ethernetEnabled = false) },
        ),
        HwCap(
            "bluetooth", NbIcons.Bluetooth, stringResource(R.string.hw_bluetooth), listOf("host", "off"),
            current = { it.bluetoothMode }, set = { h, m -> h.copy(bluetoothMode = m) },
        ),
        HwCap(
            "cell", NbIcons.SignalCellular, stringResource(R.string.hw_cell), listOf("host", "simulated", "off"),
            current = { if (it.simMode == "host_share") "host" else it.simMode },
            set = { h, m -> h.copy(simMode = if (m == "host") "host_share" else m) },
        ),
        HwCap(
            "sensors", NbIcons.Sensors, stringResource(R.string.hw_sensors), listOf("host", "simulated", "off"),
            current = { it.sensorMode }, set = { h, m -> h.copy(sensorMode = m) },
        ),
        HwCap(
            "vibrate", NbIcons.Vibration, stringResource(R.string.hw_vibrate), listOf("host", "simulated", "off"),
            current = { it.vibrateMode }, set = { h, m -> h.copy(vibrateMode = m) },
        ),
        HwCap(
            "battery", NbIcons.Battery, stringResource(R.string.hw_battery), listOf("host", "simulated", "off"),
            current = { it.batteryMode }, set = { h, m -> h.copy(batteryMode = m) },
        ),
    )

    Column(
        Modifier.fillMaxSize().systemBarsPadding().verticalScroll(rememberScrollState())
            .padding(start = 16.dp, end = 16.dp, top = 8.dp, bottom = 24.dp),
        verticalArrangement = Arrangement.spacedBy(14.dp),
    ) {
        BackBar(title = stringResource(R.string.hw_title)) { nav.popBackStack() }
        Row(verticalAlignment = Alignment.CenterVertically, modifier = Modifier.fillMaxWidth()) {
            Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(2.dp)) {
                Text(stringResource(R.string.hw_title), style = ui(Nb.T16, 600))
                Text(stringResource(R.string.hw_sub), style = ui(Nb.T12, 400, Nb.Text3))
            }
            Text(
                stringResource(R.string.hw_reset),
                style = ui(Nb.T12_5, 500, Nb.Green),
                modifier = Modifier.clip(RoundedCornerShape(Nb.RPill)).clickable { edit { HardwareProfile() } }
                    .padding(horizontal = 10.dp, vertical = 6.dp),
            )
        }
        // 3 × 3 capability cards
        for (row in caps.chunked(3)) {
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp), modifier = Modifier.fillMaxWidth()) {
                row.forEach { cap ->
                    HwCard(cap, hw, Modifier.weight(1f)) { editing = cap }
                }
                repeat(3 - row.size) { Spacer(Modifier.weight(1f)) }
            }
        }
        PrimaryButton(stringResource(R.string.hw_apply)) {
            vm.applyHardware(id)
            nav.popBackStack()
        }
        Text(stringResource(R.string.hw_note), style = ui(Nb.T11, 400, Nb.Text4).copy(lineHeight = Nb.T11 * 1.45))
    }

    editing?.let { cap ->
        Dialog(onDismissRequest = { editing = null }) {
            Column(
                Modifier.widthIn(max = 420.dp).fillMaxWidth().clip(RoundedCornerShape(Nb.R24)).background(Nb.Bg).padding(20.dp),
                verticalArrangement = Arrangement.spacedBy(12.dp),
            ) {
                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                    NbIcon(cap.icon, 24.dp, Nb.Green)
                    Text(cap.title, style = ui(Nb.T16, 600))
                }
                val cur = cap.current(hw)
                cap.modes.forEach { mode ->
                    Row(
                        Modifier.fillMaxWidth().clip(RoundedCornerShape(Nb.R12))
                            .background(if (mode == cur) Nb.Surface2 else Nb.Surface)
                            .clickable { edit { cap.set(it, mode) }; editing = null }
                            .padding(horizontal = 14.dp, vertical = 12.dp),
                        verticalAlignment = Alignment.CenterVertically,
                    ) {
                        Text(modeLabel(mode), style = ui(Nb.T14, if (mode == cur) 600 else 400, if (mode == cur) Nb.Green else Nb.Text))
                        Spacer(Modifier.weight(1f))
                        if (mode == cur) Text("✓", style = ui(Nb.T14, 600, Nb.Green))
                    }
                }
                Text(cap.detail(hw), style = mono(Nb.T10_5, 400, Nb.Text3))
            }
        }
    }
}

@Composable
private fun modeLabel(mode: String): String = when (mode) {
    "host" -> stringResource(R.string.hw_mode_host)
    "simulated" -> stringResource(R.string.hw_mode_sim)
    else -> stringResource(R.string.hw_mode_off)
}

@Composable
private fun modeLabelColor(mode: String): Color = when (mode) {
    "host" -> Nb.Green
    "simulated" -> Nb.Accent
    else -> Nb.Text3
}

@Composable
private fun HwCard(cap: HwCap, hw: HardwareProfile, modifier: Modifier, onClick: () -> Unit) {
    val mode = cap.current(hw)
    val color = modeLabelColor(mode)
    Column(
        modifier.clip(RoundedCornerShape(Nb.R16)).background(Nb.Surface)
            .border(0.75.dp, if (mode == "off") Nb.Outline else Nb.Green.copy(alpha = 0.28f), RoundedCornerShape(Nb.R16))
            .clickable(onClick = onClick).padding(horizontal = 8.dp, vertical = 12.dp),
        verticalArrangement = Arrangement.spacedBy(6.dp),
    ) {
        Box(
            Modifier.size(40.dp).clip(RoundedCornerShape(Nb.R12)).background(color.copy(alpha = 0.14f)),
            contentAlignment = Alignment.Center,
        ) { NbIcon(cap.icon, 22.dp, color) }
        Text(cap.title, style = ui(Nb.T13, 600), maxLines = 1, textAlign = TextAlign.Start, modifier = Modifier.fillMaxWidth())
        Text(modeLabel(mode), style = ui(Nb.T11, 400, color), maxLines = 1, modifier = Modifier.fillMaxWidth())
    }
}
