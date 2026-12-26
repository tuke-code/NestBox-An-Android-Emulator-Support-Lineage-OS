package app.nestbox.ui.screens

import androidx.activity.compose.BackHandler
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.systemBarsPadding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.annotation.StringRes
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.navigation.NavHostController
import app.nestbox.R
import app.nestbox.ui.AppViewModel
import app.nestbox.ui.Routes
import app.nestbox.ui.WizardDraft
import app.nestbox.ui.components.BackBar
import app.nestbox.ui.components.CardRows
import app.nestbox.ui.components.ChoiceChip
import app.nestbox.ui.components.InfoRow
import app.nestbox.ui.components.KeyValueRow
import app.nestbox.ui.components.NbIcon
import app.nestbox.ui.components.NbIcons
import app.nestbox.ui.components.NbToggle
import app.nestbox.ui.components.PrimaryButton
import app.nestbox.ui.components.SelectCard
import app.nestbox.ui.components.Tag
import app.nestbox.vm.Catalog
import app.nestbox.ui.theme.Nb
import app.nestbox.ui.theme.mono
import app.nestbox.ui.theme.ui

private val titleRes = listOf(
    R.string.wiz_step_choose, R.string.wiz_step_performance, R.string.wiz_step_features, R.string.wiz_step_review,
)

private data class WizToggle(
    @StringRes val labelRes: Int, @StringRes val subRes: Int,
    val on: (WizardDraft) -> Boolean, val flip: (WizardDraft) -> WizardDraft,
)

private val wizToggles = listOf(
    WizToggle(R.string.wiz_feature_root, R.string.wiz_feature_root_sub, { it.root }, { it.copy(root = !it.root) }),
    WizToggle(R.string.wiz_feature_google, R.string.wiz_feature_google_sub, { it.gms }, { it.copy(gms = !it.gms) }),
    WizToggle(R.string.wiz_feature_shared, R.string.wiz_feature_shared_sub, { it.shared }, { it.copy(shared = !it.shared) }),
    WizToggle(R.string.wiz_feature_afk, R.string.wiz_feature_afk_sub, { it.keepAlive }, { it.copy(keepAlive = !it.keepAlive) }),
)

fun tagColor(tag: String) = when (tag) {
    "STABLE" -> Nb.Green
    "BETA" -> Nb.BetaTag
    else -> Nb.ChipText
}

@OptIn(ExperimentalLayoutApi::class)
@Composable
fun WizardScreen(vm: AppViewModel, nav: NavHostController) {
    val step by vm.wizardStep.collectAsStateWithLifecycle()
    val d by vm.draft.collectAsStateWithLifecycle()
    val back = { if (step == 0) nav.popBackStack() else vm.wizardStep.value = step - 1 }
    val importPicker = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) vm.setDraftImport(uri)
    }
    val hasGoogle = Catalog.rom(d.rom).let { it.gms || it.source == Catalog.Source.Import }
    val needsFile = Catalog.rom(d.rom).source == Catalog.Source.Import && d.importUri == null
    BackHandler(enabled = step > 0) { vm.wizardStep.value = step - 1 }

    Column(
        Modifier.fillMaxSize().systemBarsPadding().padding(start = 16.dp, end = 16.dp, top = 8.dp, bottom = 16.dp),
        verticalArrangement = Arrangement.spacedBy(18.dp),
    ) {
        BackBar(
            if (step == 0) NbIcons.Close else NbIcons.Back, stringResource(R.string.wiz_title_new_machine),
            "${step + 1} / 4", trailingSize = Nb.T12,
        ) { back() }
        Row(Modifier.padding(horizontal = 4.dp), horizontalArrangement = Arrangement.spacedBy(6.dp)) {
            repeat(4) { i ->
                Box(Modifier.weight(1f).height(4.dp).clip(RoundedCornerShape(2.dp)).background(if (i <= step) Nb.Accent else Nb.Surface3))
            }
        }
        Text(stringResource(titleRes[step]), style = ui(Nb.T24, 600), modifier = Modifier.padding(start = 4.dp, top = 4.dp))

        Column(Modifier.weight(1f).verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            when (step) {
                0 -> {
                    Catalog.romsFor(d.engine).forEach { r ->
                        val sel = r.id == d.rom
                        val isImport = r.source == Catalog.Source.Import
                        SelectCard(sel, {
                            vm.editDraft { it.copy(rom = r.id) }
                            if (isImport) importPicker.launch(arrayOf("*/*"))
                        }) {
                            NbIcon(NbIcons.rom(r.id), 22.dp, if (sel) Nb.Accent else Nb.Text3)
                            Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(3.dp)) {
                                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                                    Text(stringResource(r.nameRes), style = ui(Nb.T15, 500))
                                    Tag(r.tag, tagColor(r.tag), small = true)
                                }
                                Text(if (isImport && sel && d.importName != null) d.importName!! else stringResource(r.subRes), style = mono(Nb.T11))
                            }
                        }
                    }
                }

                1 -> Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
                    Column(Modifier.padding(horizontal = 4.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                        Text(stringResource(R.string.wiz_name), style = ui(Nb.T12, 400, Nb.Text3))
                        BasicTextField(
                            value = d.name,
                            onValueChange = { n -> vm.editDraft { it.copy(name = n) } },
                            singleLine = true,
                            textStyle = ui(Nb.T15),
                            cursorBrush = SolidColor(Nb.Accent),
                            modifier = Modifier.fillMaxWidth(),
                            decorationBox = { inner ->
                                Box(
                                    Modifier.fillMaxWidth().height(48.dp).clip(RoundedCornerShape(Nb.R12)).background(Nb.Surface)
                                        .padding(horizontal = 14.dp),
                                    contentAlignment = Alignment.CenterStart,
                                ) { inner() }
                            },
                        )
                    }
                    Catalog.presets.forEach { p ->
                        val sel = p.id == d.preset
                        SelectCard(sel, { vm.editDraft { it.copy(preset = p.id) } }) {
                            NbIcon(NbIcons.preset(p.id), 22.dp, if (sel) Nb.Accent else Nb.Text3)
                            Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(3.dp)) {
                                Text(stringResource(p.nameRes), style = ui(Nb.T15, 500))
                                Text(stringResource(p.subRes), style = mono(Nb.T11))
                            }
                        }
                    }
                    Column(Modifier.padding(horizontal = 4.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Text(stringResource(R.string.wiz_resolution), style = ui(Nb.T12, 400, Nb.Text3))
                        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                            Catalog.resolutions.forEach { r ->
                                ChoiceChip(r, r == d.res, isMono = true) { vm.editDraft { it.copy(res = r) } }
                            }
                        }
                        Catalog.resolutionNoteRes(d.res).takeIf { it != 0 }?.let { Text(stringResource(it), style = ui(Nb.T12, 400, Nb.Text3)) }
                    }
                    Text(
                        stringResource(R.string.wiz_limits_note),
                        style = ui(Nb.T12, 400, Nb.Text3).copy(lineHeight = Nb.T12 * 1.45),
                        modifier = Modifier.padding(horizontal = 4.dp),
                    )
                }

                // Only a system with Google has something to switch off
                2 -> CardRows(wizToggles.filter { it.labelRes != R.string.wiz_feature_google || hasGoogle }) { t ->
                    InfoRow(
                        null, stringResource(t.labelRes), stringResource(t.subRes), titleSize = Nb.T15, padV = 14.dp,
                        onClick = { vm.editDraft(t.flip) },
                    ) {
                        NbToggle(t.on(d))
                    }
                }

                else -> {
                    val rom = Catalog.rom(d.rom)
                    val p = Catalog.preset(d.preset)
                    val extras = listOfNotNull(
                        stringResource(R.string.wiz_feature_root).takeIf { d.root },
                        stringResource(R.string.wiz_feature_google).takeIf { d.gms && hasGoogle },
                        stringResource(R.string.wiz_share_short).takeIf { d.shared },
                    )
                    CardRows(
                        listOf(
                            stringResource(R.string.wiz_summary_name) to d.name,
                            stringResource(R.string.wiz_summary_system) to stringResource(rom.nameRes),
                            stringResource(R.string.wiz_summary_preset) to stringResource(p.nameRes),
                            stringResource(R.string.wiz_summary_limits) to stringResource(R.string.detail_cores_ram, p.cores, p.ramGb),
                            stringResource(R.string.wiz_summary_display) to "${d.res} · ${p.fps} fps",
                            stringResource(R.string.wiz_summary_extras) to
                                extras.joinToString(" · ").ifEmpty { stringResource(R.string.wiz_extras_none) },
                        )
                    ) { (k, v) -> KeyValueRow(k, v) }
                    Text(
                        stringResource(R.string.wiz_review_note, stringResource(rom.sizeRes)) +
                            if (rom.source == Catalog.Source.Import) "" else stringResource(R.string.wiz_review_note_extra, rom.size),
                        style = ui(Nb.T12, 400, Nb.Text3).copy(lineHeight = Nb.T12 * 1.5),
                        modifier = Modifier.padding(horizontal = 4.dp, vertical = 4.dp),
                    )
                }
            }
        }
        PrimaryButton(stringResource(if (step == 3) R.string.wiz_create_start else R.string.action_next)) {
            if (step == 0 && needsFile) importPicker.launch(arrayOf("*/*"))
            else if (step < 3) vm.wizardStep.value = step + 1
            else {
                val id = vm.createFromDraft()
                nav.navigate(Routes.run(id)) { popUpTo(Routes.Home) }
            }
        }
    }
}
