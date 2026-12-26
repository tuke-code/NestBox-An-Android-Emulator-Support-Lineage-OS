package app.nestbox.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.systemBarsPadding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.navigation.NavHostController
import app.nestbox.R
import app.nestbox.ui.AppViewModel
import app.nestbox.ui.components.BackBar
import app.nestbox.ui.components.CardRows
import app.nestbox.ui.components.ChoiceChip
import app.nestbox.ui.components.InfoRow
import app.nestbox.ui.components.KeyValueRow
import app.nestbox.ui.components.ListCard
import app.nestbox.ui.components.NbIcon
import app.nestbox.ui.components.NbIcons
import app.nestbox.ui.components.NbToggle
import app.nestbox.ui.components.PrimaryButton
import app.nestbox.ui.components.SectionLabel
import app.nestbox.vm.Catalog
import app.nestbox.ui.theme.Nb
import app.nestbox.ui.theme.mono
import app.nestbox.ui.theme.ui

@OptIn(ExperimentalLayoutApi::class)
@Composable
fun SpoofScreen(vm: AppViewModel, nav: NavHostController, id: String) {
    val vms by vm.vms.collectAsStateWithLifecycle()
    val v = vms.firstOrNull { it.id == id } ?: return
    val sp by vm.spoofDraft.collectAsStateWithLifecycle()
    val rg = Catalog.region(sp.region)
    val place = Catalog.place(sp.place)
    val edit = { change: (app.nestbox.vm.SpoofProfile) -> app.nestbox.vm.SpoofProfile -> vm.spoofDraft.value = change(vm.spoofDraft.value) }

    Column(
        Modifier.fillMaxSize().systemBarsPadding().verticalScroll(rememberScrollState())
            .padding(start = 16.dp, end = 16.dp, top = 8.dp, bottom = 16.dp),
        verticalArrangement = Arrangement.spacedBy(18.dp),
    ) {
        BackBar(title = stringResource(R.string.spoof_title), trailing = v.name) { nav.popBackStack() }
        // Map placeholder (phase 6: real map with long-press to drop a pin)
        Box(
            Modifier.fillMaxWidth().height(190.dp).clip(RoundedCornerShape(Nb.R24)).background(Nb.MapBg)
                .drawBehind {
                    val step = 24.dp.toPx()
                    var y = step - 1f
                    while (y < size.height) { drawLine(Nb.MapLine, Offset(0f, y), Offset(size.width, y), 1.dp.toPx()); y += step }
                    var x = step - 1f
                    while (x < size.width) { drawLine(Nb.MapLine, Offset(x, 0f), Offset(x, size.height), 1.dp.toPx()); x += step }
                },
        ) {
            Box(Modifier.align(Alignment.Center).offset(y = (-20).dp)) { NbIcon(NbIcons.Pin, 40.dp, Nb.Accent) }
            Text(
                place.coords, style = mono(Nb.T11_5, 400, Nb.Text),
                modifier = Modifier.align(Alignment.BottomStart).padding(12.dp).clip(RoundedCornerShape(10.dp))
                    .background(Nb.CoordsChip).padding(horizontal = 10.dp, vertical = 6.dp),
            )
            Text(
                stringResource(R.string.spoof_map_hint), style = mono(Nb.T10_5, 400, Nb.Text4),
                modifier = Modifier.align(Alignment.TopEnd).padding(12.dp),
            )
        }
        Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
            SectionLabel(stringResource(R.string.spoof_location))
            if (Catalog.rom(v.romId).sdk < 31) Text(stringResource(R.string.spoof_needs_android12), style = ui(Nb.T12, 400, Nb.Text3))
            else FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Catalog.places.forEach { p -> ChoiceChip(stringResource(p.labelRes), p.name == sp.place) { edit { it.copy(place = p.name) } } }
            }
        }
        Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
            SectionLabel(stringResource(R.string.spoof_region))
            FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Catalog.regions.forEach { r ->
                    val regionLabel = if (r.code == "Off") stringResource(R.string.region_off) else r.code
                    ChoiceChip(regionLabel, r.code == sp.region, isMono = true, squared = true) { edit { it.copy(region = r.code) } }
                }
            }
            val off = rg.code == "Off"
            val details = listOf(
                stringResource(R.string.spoof_carrier) to if (off) stringResource(R.string.region_real_sim) else rg.carrier,
                "MCC / MNC" to rg.mcc,
                stringResource(R.string.spoof_timezone) to if (off) stringResource(R.string.spoof_device_value) else rg.tz,
                stringResource(R.string.spoof_locale) to if (off) stringResource(R.string.spoof_device_value) else rg.locale,
            )
            CardRows(details) { (k, value) ->
                KeyValueRow(k, value, kSize = Nb.T13, vSize = Nb.T12_5)
            }
        }
        Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
            SectionLabel(stringResource(R.string.spoof_device_identity))
            FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Catalog.devices.forEach { d ->
                    val deviceLabel = if (d == "Real device") stringResource(R.string.device_real) else d
                    ChoiceChip(deviceLabel, d == sp.device) { edit { it.copy(device = d) } }
                }
            }
        }
        ListCard {
            InfoRow(
                NbIcons.Gamepad, stringResource(R.string.spoof_joystick), stringResource(R.string.spoof_joystick_sub),
                iconTint = Nb.Text3, padV = 14.dp, onClick = { edit { it.copy(joystick = !it.joystick) } },
            ) { NbToggle(sp.joystick) }
        }
        Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
            SectionLabel(stringResource(R.string.spoof_device_ids))
            CardRows(
                listOf(
                    stringResource(R.string.spoof_android_id) to (sp.androidId ?: stringResource(R.string.spoof_own)),
                    stringResource(R.string.spoof_mac) to (sp.mac ?: stringResource(R.string.spoof_default)),
                    stringResource(R.string.spoof_local_ip) to (sp.ip ?: stringResource(R.string.spoof_default)),
                )
            ) { (k, value) -> KeyValueRow(k, value, kSize = Nb.T13, vSize = Nb.T12_5) }
            FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                ChoiceChip(stringResource(R.string.spoof_new_random), false) { edit { app.nestbox.bridge.Spoof.randomIdentity(it) } }
                ChoiceChip(stringResource(R.string.spoof_defaults), false) { edit { it.copy(androidId = null, mac = null, ip = null, device = Catalog.devices[0]) } }
            }
            Text(
                stringResource(R.string.spoof_ids_note),
                style = ui(Nb.T12, 400, Nb.Text3).copy(lineHeight = Nb.T12 * 1.4), modifier = Modifier.padding(horizontal = 4.dp),
            )
        }
        PrimaryButton(stringResource(R.string.spoof_apply)) {
            vm.applySpoof(v.id)
            nav.popBackStack()
        }
    }
}
