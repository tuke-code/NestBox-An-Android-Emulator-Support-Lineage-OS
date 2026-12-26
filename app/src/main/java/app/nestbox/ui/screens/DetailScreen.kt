package app.nestbox.ui.screens

import androidx.annotation.StringRes
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.layout.ContentScale
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.widthIn
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.window.Dialog
import app.nestbox.ui.components.PillButton
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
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
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.navigation.NavHostController
import app.nestbox.R
import app.nestbox.ui.AppViewModel
import app.nestbox.ui.Routes
import app.nestbox.ui.components.BackBar
import app.nestbox.ui.components.CardRows
import app.nestbox.ui.components.InfoRow
import app.nestbox.ui.components.ListCard
import app.nestbox.ui.components.NbIcon
import app.nestbox.ui.components.NbIcons
import app.nestbox.ui.components.NbToggle
import app.nestbox.ui.components.PrimaryButton
import app.nestbox.ui.components.SecondaryButton
import app.nestbox.ui.components.SectionLabel
import app.nestbox.ui.components.StatusDot
import app.nestbox.vm.Catalog
import app.nestbox.vm.Snapshot
import app.nestbox.vm.VmConfig
import app.nestbox.vm.VmStatus
import app.nestbox.ui.theme.Nb
import app.nestbox.ui.theme.mono
import app.nestbox.ui.theme.ui

private data class SysToggle(val key: String, val icon: ImageVector, @StringRes val labelRes: Int, @StringRes val subRes: Int, val on: (VmConfig) -> Boolean)

private val sysToggles = listOf(
    SysToggle("root", NbIcons.Root, R.string.detail_root, R.string.detail_root_sub) { it.root },
    SysToggle("gms", NbIcons.Shop, R.string.detail_google_services, R.string.detail_google_services_sub) { it.gms },
    SysToggle("keepAlive", NbIcons.ScreenOff, R.string.detail_run_screen_off, R.string.detail_run_screen_off_sub) { it.keepAlive },
)

private data class Maint(val icon: ImageVector, val key: String, @StringRes val titleRes: Int, @StringRes val subRes: Int, val danger: Boolean = false)

@Composable
fun DetailScreen(vm: AppViewModel, nav: NavHostController, id: String) {
    val vms by vm.vms.collectAsStateWithLifecycle()
    vm.states.collectAsStateWithLifecycle().value
    // Deleting removes the machine while this screen is still up.
    val v = vms.firstOrNull { it.id == id } ?: return
    val st = vm.status(v)
    val p = Catalog.preset(v.preset)
    val poweredOffToast = stringResource(R.string.toast_machine_powered_off)
    var confirmDelete by remember { mutableStateOf(false) }
    /** "preset" or "display" while its picker is open. */
    var picking by remember { mutableStateOf<String?>(null) }
    var deleting by remember { mutableStateOf(false) }

    Column(
        Modifier.fillMaxSize().systemBarsPadding().verticalScroll(rememberScrollState())
            .padding(start = 16.dp, end = 16.dp, top = 8.dp, bottom = 24.dp),
        verticalArrangement = Arrangement.spacedBy(18.dp),
    ) {
        BackBar { nav.popBackStack() }
        Column(Modifier.padding(horizontal = 4.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
            Text(v.name, style = ui(Nb.T26, 600).copy(lineHeight = Nb.T26 * 1.15))
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                StatusDot(statusColor(st))
                Text(statusLabel(st), style = ui(Nb.T13, 400, Nb.Text2))
                Text("·", style = ui(Nb.T13, 400, Nb.PoweredOff))
                Text(stringResource(Catalog.rom(v.romId).shortRes) + " · " + stringResource(Catalog.mode(v.engine).nameRes), style = mono(Nb.T12))
            }
            // Why the last start failed, and where its logs went.
            vm.failure(v.id)?.let { f ->
                Text(f.message, style = ui(Nb.T13, 400, Nb.Red).copy(lineHeight = Nb.T13 * 1.4))
                if (f.logsDir != null) Text(stringResource(R.string.detail_logs, f.logsDir), style = mono(Nb.T11))
            }
        }
        if (st == VmStatus.Running || st == VmStatus.Booting) {
            // Minimized machine, VMOS-style: its last screen with Enter and Power off.
            MachinePreview(vm, v.id, v.res, st == VmStatus.Booting)
            Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                PrimaryButton(stringResource(R.string.detail_enter), Modifier.weight(1f), NbIcons.OpenInFull) { nav.navigate(Routes.run(v.id)) }
                SecondaryButton(stringResource(R.string.action_power_off), NbIcons.Power) {
                    vm.stop(v.id)
                    vm.showToast(poweredOffToast)
                }
            }
        } else {
            Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                val label = if (st == VmStatus.Killed) stringResource(R.string.action_resume) else stringResource(R.string.action_start)
                PrimaryButton(label, Modifier.weight(1f), NbIcons.Play) {
                    vm.start(v.id)
                    nav.navigate(Routes.run(v.id))
                }
            }
        }
        // Shortcut tiles
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            val regionLabel = if (v.spoof.region == "Off") stringResource(R.string.region_off) else v.spoof.region
            val placeLabel = stringResource(Catalog.place(v.spoof.place).labelRes)
            val spoofSub = if (v.spoof.region == "Off" && v.spoof.place == "Real location") regionLabel else "$placeLabel · $regionLabel"
            Tile(NbIcons.Spoof, stringResource(R.string.detail_spoof), spoofSub, Modifier.weight(1f)) {
                vm.openSpoof(v.id)
                nav.navigate(Routes.spoof(v.id))
            }
            Tile(NbIcons.Transfer, stringResource(R.string.detail_transfer), stringResource(R.string.detail_transfer_sub), Modifier.weight(1f)) { nav.navigate(Routes.transfer(v.id)) }
            Tile(NbIcons.Terminal, "ADB", stringResource(R.string.detail_adb_sub), Modifier.weight(1f)) { vm.copyAdb() }
        }
        DeviceMappingSummary(v.hardware) {
            vm.openHardware(v.id)
            nav.navigate(Routes.hardware(v.id))
        }
        Section(stringResource(R.string.section_system)) {
            // Only a system with Google has something to switch off
            val hasGoogle = Catalog.rom(v.romId).let { it.gms || it.source == Catalog.Source.Import }
            CardRows(sysToggles.filter { it.key != "gms" || hasGoogle }) { t ->
                InfoRow(t.icon, stringResource(t.labelRes), stringResource(t.subRes), onClick = { vm.toggle(v.id, t.key) }) { NbToggle(t.on(v)) }
            }
        }
        if (Catalog.rom(v.romId).gms && v.gms) Section(stringResource(R.string.section_google)) {
            CardRows(listOf(Unit)) {
                InfoRow(
                    NbIcons.Shop, stringResource(R.string.detail_register_google), stringResource(R.string.detail_register_google_sub),
                    onClick = { vm.registerWithGoogle(v.id) },
                )
            }
        }
        Section(stringResource(R.string.section_performance)) {
            CardRows(
                listOf(
                    Triple(NbIcons.preset(p.id), stringResource(R.string.detail_preset), stringResource(p.nameRes)),
                    Triple(NbIcons.Memory, stringResource(R.string.detail_cpu_memory), stringResource(R.string.detail_cores_ram, p.cores, p.ramGb)),
                    Triple(NbIcons.AspectRatio, stringResource(R.string.detail_display), "${v.res} · ${p.fps} fps"),
                    Triple(NbIcons.Thermostat, stringResource(R.string.detail_thermal_guard), stringResource(R.string.detail_thermal_value)),
                )
            ) { (icon, k, value) ->
                val pick = when (k) { "Preset" -> "preset"; "Display" -> "display"; else -> null }
                InfoRow(icon, k, titleWeight = 400, onClick = pick?.let { { picking = it } }) {
                    Text(value, style = mono(Nb.T12, 400, if (pick != null) Nb.Accent else Nb.Text2))
                }
            }
        }
        Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Row(Modifier.padding(horizontal = 4.dp), verticalAlignment = Alignment.CenterVertically) {
                Text(stringResource(R.string.detail_snapshots), style = ui(Nb.T13, 400, Nb.Text3), modifier = Modifier.weight(1f))
                Row(
                    Modifier.heightIn(min = 40.dp).clip(RoundedCornerShape(Nb.R12)).clickable { vm.takeSnapshot(v.id) }
                        .padding(horizontal = 4.dp),
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.spacedBy(4.dp),
                ) {
                    NbIcon(NbIcons.Add, 20.dp, Nb.Accent)
                    Text(stringResource(R.string.detail_take), style = ui(Nb.T14, 500, Nb.Accent))
                }
            }
            val snaps = v.snapshots.ifEmpty {
                listOf(Snapshot(stringResource(R.string.detail_no_snapshots), stringResource(R.string.detail_no_snapshots_sub), "—"))
            }
            CardRows(snaps) { s ->
                InfoRow(NbIcons.History, s.name, "${s.time} · ${s.size}", padV = 12.dp, titleWeight = 400, subMono = true) {
                    Text(stringResource(R.string.detail_restore), style = ui(Nb.T13, 400, Nb.Text2))
                }
            }
        }
        Section(stringResource(R.string.section_maintenance)) {
            val maint = listOf(
                Maint(NbIcons.Share, "export", R.string.detail_export_machine, R.string.detail_export_machine_sub),
                Maint(NbIcons.Build, "repair", R.string.detail_repair_boot, R.string.detail_repair_boot_sub),
                Maint(NbIcons.Clean, "trim", R.string.detail_trim_cache, R.string.detail_trim_cache_sub),
                Maint(NbIcons.RestartAlt, "reset", R.string.detail_factory_reset, R.string.detail_factory_reset_sub, danger = true),
                Maint(NbIcons.Delete, "delete", R.string.detail_delete_machine, R.string.detail_delete_machine_sub, danger = true),
            )
            val toasts = mapOf(
                "export" to stringResource(R.string.detail_toast_export, v.name),
                "repair" to stringResource(R.string.detail_toast_repair),
                "trim" to stringResource(R.string.detail_toast_trim),
                "reset" to stringResource(R.string.detail_toast_factory_reset),
            )
            CardRows(maint) { m ->
                val c = if (m.danger) Nb.Red else Nb.Text
                InfoRow(
                    m.icon, stringResource(m.titleRes), stringResource(m.subRes), titleColor = c, iconTint = c,
                    titleWeight = 400, padV = 14.dp,
                    onClick = { if (m.key == "delete") confirmDelete = true else vm.showToast(toasts[m.key].orEmpty()) },
                )
            }
        }
    }

    picking?.let { what ->
        val options = if (what == "preset") Catalog.presets.map { Triple(it.id, stringResource(it.nameRes), stringResource(it.subRes)) }
        else Catalog.resolutions.map { Triple(it, it, stringResource(Catalog.resolutionNoteRes(it).takeIf { r -> r != 0 } ?: R.string.empty_string)) }
        val current = if (what == "preset") v.preset else v.res
        Dialog(onDismissRequest = { picking = null }) {
            Column(
                Modifier.widthIn(max = 420.dp).fillMaxWidth().clip(RoundedCornerShape(Nb.R24)).background(Nb.Bg).padding(20.dp),
                verticalArrangement = Arrangement.spacedBy(10.dp),
            ) {
                Text(stringResource(if (what == "preset") R.string.detail_preset else R.string.detail_display), style = ui(Nb.T16, 600))
                if (st == VmStatus.Running || st == VmStatus.Booting) {
                    Text(stringResource(R.string.detail_applies_next_start), style = ui(Nb.T13, 400, Nb.Text2))
                }
                CardRows(options) { (id, name, sub) ->
                    InfoRow(
                        if (what == "preset") NbIcons.preset(id) else NbIcons.AspectRatio, name, sub.ifBlank { null },
                        titleWeight = if (id == current) 600 else 400,
                        titleColor = if (id == current) Nb.Accent else Nb.Text,
                        onClick = {
                            if (what == "preset") vm.setPreset(v.id, id) else vm.setResolution(v.id, id)
                            picking = null
                        },
                    )
                }
            }
        }
    }

    if (confirmDelete) {
        Dialog(onDismissRequest = { if (!deleting) confirmDelete = false }) {
            Column(
                Modifier.widthIn(max = 420.dp).fillMaxWidth().clip(RoundedCornerShape(Nb.R24)).background(Nb.Bg).padding(20.dp),
                verticalArrangement = Arrangement.spacedBy(14.dp),
            ) {
                Text(stringResource(R.string.detail_delete_title, v.name), style = ui(Nb.T16, 600))
                Text(
                    stringResource(R.string.detail_delete_body),
                    style = ui(Nb.T14, 400, Nb.Text2).copy(lineHeight = Nb.T14 * 1.5),
                )
                Row(horizontalArrangement = Arrangement.spacedBy(10.dp), verticalAlignment = Alignment.CenterVertically) {
                    Box(
                        Modifier.weight(1f).height(52.dp).clip(RoundedCornerShape(Nb.RPill)).background(Nb.Red)
                            .clickable(enabled = !deleting) {
                                deleting = true
                                vm.deleteMachine(v.id) {
                                    confirmDelete = false
                                    nav.popBackStack(Routes.Home, inclusive = false)
                                }
                            },
                        contentAlignment = Alignment.Center,
                    ) { Text(if (deleting) stringResource(R.string.action_deleting) else stringResource(R.string.action_delete), style = ui(Nb.T16, 600, Nb.Bg)) }
                    PillButton(stringResource(R.string.action_cancel)) { if (!deleting) confirmDelete = false }
                }
            }
        }
    }
}

/** The guest's last frame, saved when it was minimized, with live memory and temperature. */
@Composable
private fun MachinePreview(vm: AppViewModel, id: String, res: String, booting: Boolean) {
    val frames by vm.frames.collectAsStateWithLifecycle()
    val stamp = frames[id] ?: 0L
    val file = vm.lastFrameFile(id)
    val bitmap = remember(stamp, file.lastModified()) {
        if (file.isFile) runCatching { android.graphics.BitmapFactory.decodeFile(file.path)?.asImageBitmap() }.getOrNull() else null
    }
    val health by remember(id) { vm.health(id) }.collectAsStateWithLifecycle(null)
    val (w, h) = res.split('×', 'x').map { it.trim().toFloatOrNull() ?: 1f }.let { (it.getOrElse(0) { 9f }) to (it.getOrElse(1) { 16f }) }
    Column(verticalArrangement = Arrangement.spacedBy(8.dp), horizontalAlignment = Alignment.CenterHorizontally, modifier = Modifier.fillMaxWidth()) {
        Box(
            Modifier.height(360.dp).aspectRatio(w / h).clip(RoundedCornerShape(Nb.R20)).background(Nb.BgDeep)
                .border(1.dp, Nb.Surface3, RoundedCornerShape(Nb.R20)),
            contentAlignment = Alignment.Center,
        ) {
            if (bitmap != null) {
                androidx.compose.foundation.Image(bitmap, null, Modifier.fillMaxSize(), contentScale = ContentScale.Crop)
            } else {
                Text(if (booting) stringResource(R.string.detail_starting) else stringResource(R.string.detail_guest_screen), style = mono(Nb.T11, 400, Nb.Text4))
            }
        }
        val hh = health
        if (hh != null) {
            val ram = String.format(java.util.Locale.US, "%.1f GB", hh.ramBytes / 1e9)
            Text(stringResource(R.string.detail_ram_temp, ram, hh.tempC), style = mono(Nb.T11, 400, Nb.Text3))
        }
    }
}

@Composable
private fun Section(title: String, content: @Composable () -> Unit) {
    Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
        SectionLabel(title)
        content()
    }
}

@Composable
private fun Tile(icon: ImageVector, label: String, sub: String, modifier: Modifier, onClick: () -> Unit) {
    Column(
        modifier.clip(RoundedCornerShape(Nb.R20)).background(Nb.Surface).clickable(onClick = onClick)
            .padding(horizontal = 8.dp, vertical = 14.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.spacedBy(6.dp),
    ) {
        NbIcon(icon, 24.dp, Nb.Accent)
        Text(label, style = ui(Nb.T13, 500))
        Text(sub, style = mono(Nb.T10_5), textAlign = TextAlign.Center, modifier = Modifier.fillMaxWidth())
    }
}
