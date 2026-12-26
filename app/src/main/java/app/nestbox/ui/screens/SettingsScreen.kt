package app.nestbox.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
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
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import androidx.compose.ui.window.Dialog
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import androidx.navigation.NavHostController
import app.nestbox.BuildConfig
import app.nestbox.R
import app.nestbox.settings.AppLanguage
import app.nestbox.settings.AppSettings
import app.nestbox.settings.NavButtons
import app.nestbox.settings.ScreenFit
import app.nestbox.ui.AppViewModel
import app.nestbox.ui.Routes
import app.nestbox.ui.components.BackBar
import app.nestbox.ui.components.CardRows
import app.nestbox.ui.components.InfoRow
import app.nestbox.ui.components.NbIcon
import app.nestbox.ui.components.NbIcons
import app.nestbox.ui.components.NbToggle
import app.nestbox.ui.components.SectionLabel
import app.nestbox.ui.components.SelectCard
import app.nestbox.ui.theme.Nb
import app.nestbox.ui.theme.mono
import app.nestbox.ui.theme.ui
import app.nestbox.host.HostInfo
import app.nestbox.vm.Catalog

/** One option in a choice dialog. */
private data class Option(val key: String, val label: String, val description: String)

private sealed interface Item {
    data class Switch(val icon: ImageVector, val title: String, val sub: String, val on: (AppSettings) -> Boolean, val flip: (AppSettings) -> AppSettings) : Item
    data class Choice(
        val icon: ImageVector, val title: String, val options: List<Option>,
        val selected: (AppSettings) -> String, val pick: (AppSettings, String) -> AppSettings,
        val sub: String? = null,
    ) : Item
    data class Link(val icon: ImageVector, val title: String, val sub: String, val onClick: () -> Unit) : Item
    data class Info(val icon: ImageVector, val title: String, val sub: String) : Item
}

private data class SettingsSection(val key: String, val title: String, val items: List<Item>)

private fun languageLabelRes(language: AppLanguage) = when (language) {
    AppLanguage.System -> R.string.language_system_label
    AppLanguage.Chinese -> R.string.language_chinese_label
    AppLanguage.English -> R.string.language_english_label
}

private fun languageDescriptionRes(language: AppLanguage) = when (language) {
    AppLanguage.System -> R.string.language_system_desc
    AppLanguage.Chinese -> R.string.language_chinese_desc
    AppLanguage.English -> R.string.language_english_desc
}

/**
 * App settings: Wayondroid's settings merged into the Nestbox design.
 * Kept from Wayondroid: keep screen on, on-screen buttons, screen fit, cutout, guest internet, GPU, technical info.
 * Mapped: Wayondroid's RAM and CPU sliders became the default preset, Shizuku became Xiaomi setup.
 */
@Composable
fun SettingsScreen(vm: AppViewModel, nav: NavHostController) {
    val s by vm.settings.collectAsStateWithLifecycle()
    var dialog by remember { mutableStateOf<Item.Choice?>(null) }

    val sections = listOf(
        SettingsSection(
            "app", stringResource(R.string.section_app), listOf(
                Item.Choice(
                    NbIcons.Language, stringResource(R.string.settings_language_title),
                    AppLanguage.entries.map { language ->
                        Option(
                            language.name,
                            stringResource(languageLabelRes(language)),
                            stringResource(languageDescriptionRes(language)),
                        )
                    },
                    { it.language.name },
                    { a, k -> a.copy(language = AppLanguage.valueOf(k)) },
                    sub = stringResource(R.string.settings_language_sub),
                ),
            ),
        ),
        SettingsSection(
            "machine", stringResource(R.string.section_machine_defaults), listOf(
                Item.Choice(
                    NbIcons.Balance, stringResource(R.string.settings_default_preset),
                    Catalog.presets.map { Option(it.id, stringResource(it.nameRes), stringResource(it.subRes)) },
                    { it.defaultPreset }, { a, k -> a.copy(defaultPreset = k) },
                ),
                Item.Switch(
                    NbIcons.Screen, stringResource(R.string.settings_keep_screen_on),
                    stringResource(R.string.settings_keep_screen_on_sub), { it.keepScreenOn },
                ) { it.copy(keepScreenOn = !it.keepScreenOn) },
            ),
        ),
        SettingsSection(
            "display", stringResource(R.string.section_display), listOf(
                Item.Switch(
                    NbIcons.Pip, stringResource(R.string.settings_hover_sidebar),
                    stringResource(R.string.settings_hover_sidebar_sub), { it.hoverSidebar },
                ) { it.copy(hoverSidebar = !it.hoverSidebar) },
                Item.Choice(
                    NbIcons.Touch, stringResource(R.string.settings_nav_buttons),
                    NavButtons.entries.map {
                        Option(it.name, stringResource(it.labelRes), stringResource(it.descriptionRes))
                    }, { it.navButtons.name },
                    { a, k -> a.copy(navButtons = NavButtons.valueOf(k)) },
                ),
                Item.Choice(
                    NbIcons.Fullscreen, stringResource(R.string.settings_screen_fit),
                    ScreenFit.entries.map {
                        Option(it.name, stringResource(it.labelRes), stringResource(it.descriptionRes))
                    }, { it.screenFit.name },
                    { a, k -> a.copy(screenFit = ScreenFit.valueOf(k)) },
                ),
                Item.Switch(
                    NbIcons.Phone, stringResource(R.string.settings_cutout),
                    stringResource(R.string.settings_cutout_sub), { it.avoidCutout },
                ) { it.copy(avoidCutout = !it.avoidCutout) },
            ),
        ),
        SettingsSection(
            "engine", stringResource(R.string.section_engine), listOf(
                Item.Switch(
                    NbIcons.Speed, stringResource(R.string.settings_gpu),
                    stringResource(R.string.settings_gpu_sub),
                    { it.gpuAcceleration },
                ) { it.copy(gpuAcceleration = !it.gpuAcceleration) },
                Item.Switch(
                    NbIcons.Internet, stringResource(R.string.settings_guest_internet),
                    stringResource(R.string.settings_guest_internet_sub), { it.guestInternet },
                ) { it.copy(guestInternet = !it.guestInternet) },
                Item.Switch(
                    NbIcons.Memory, stringResource(R.string.settings_low_memory),
                    stringResource(R.string.settings_low_memory_sub) + " " +
                        (if (s.lowMemoryAuto) stringResource(R.string.settings_low_memory_auto, stringResource(if (s.lowMemory) R.string.settings_on else R.string.settings_off), vm.host.ramGb) else ""),
                    { it.lowMemory },
                ) { it.copy(lowMemory = !it.lowMemory, lowMemoryAuto = false) },
                Item.Switch(
                    NbIcons.Bug, stringResource(R.string.settings_save_logs),
                    stringResource(R.string.settings_save_logs_sub), { it.saveBootLogs },
                ) { it.copy(saveBootLogs = !it.saveBootLogs) },
                Item.Switch(
                    NbIcons.Terminal, stringResource(R.string.settings_technical_info),
                    stringResource(R.string.settings_technical_info_sub), { it.technicalInfo },
                ) { it.copy(technicalInfo = !it.technicalInfo) },
            ),
        ),
        SettingsSection(
            "phone", stringResource(R.string.section_phone), listOf(
                Item.Link(
                    NbIcons.Tune, stringResource(R.string.settings_xiaomi_setup),
                    stringResource(R.string.settings_xiaomi_setup_sub),
                ) { nav.navigate(Routes.Setup) },
                Item.Info(
                    NbIcons.Memory, vm.host.deviceName,
                    "${vm.host.socName} · ${vm.host.gpu} · ${vm.host.ramGb} GB · ${vm.host.osVersion}",
                ),
            ),
        ),
        SettingsSection(
            "about", stringResource(R.string.section_about), listOf(
                Item.Info(NbIcons.Info, "Nestbox", "${BuildConfig.VERSION_NAME} (${BuildConfig.VERSION_CODE})"),
                Item.Info(NbIcons.Home, stringResource(R.string.settings_owner), "NestBox"),
                Item.Link(NbIcons.DeveloperMode, stringResource(R.string.settings_contributor), "rifatrajbd on GitHub") { vm.openWeb("https://github.com/rifatrajbd") },
                Item.Link(NbIcons.Share, stringResource(R.string.settings_source_code), "NestBox on GitHub · GPL-3.0") { vm.openWeb(Catalog.REPO) },
                Item.Info(
                    NbIcons.Text, stringResource(R.string.settings_licences),
                    if (HostInfo.realEngines) "NestBox engine · based on Wayondroid (GPL-3.0) and tawcroot (MIT)"
                    else stringResource(R.string.settings_engines_demo),
                ),
            ),
        ),
    )

    Column(
        Modifier.fillMaxSize().systemBarsPadding().verticalScroll(rememberScrollState())
            .padding(start = 16.dp, end = 16.dp, top = 8.dp, bottom = 24.dp),
        verticalArrangement = Arrangement.spacedBy(18.dp),
    ) {
        BackBar(title = stringResource(R.string.settings_title)) { nav.popBackStack() }
        sections.forEach { section ->
            Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                SectionLabel(section.title)
                CardRows(section.items) { item ->
                    when (item) {
                        is Item.Switch -> InfoRow(item.icon, item.title, item.sub, onClick = { vm.updateSettings(item.flip) }) {
                            NbToggle(item.on(s))
                        }
                        is Item.Choice -> InfoRow(item.icon, item.title, sub = item.sub, onClick = { dialog = item }) {
                            val sel = item.options.firstOrNull { it.key == item.selected(s) }
                            Text(sel?.label.orEmpty(), style = mono(Nb.T12, 400, Nb.Text2))
                        }
                        is Item.Link -> InfoRow(item.icon, item.title, item.sub, onClick = item.onClick)
                        is Item.Info -> InfoRow(item.icon, item.title, item.sub, titleWeight = 400)
                    }
                }
                if (section.key == "display") {
                    Text(
                        stringResource(R.string.settings_screen_fit_note),
                        style = ui(Nb.T12, 400, Nb.Text3), modifier = Modifier.padding(horizontal = 4.dp),
                    )
                }
            }
        }
    }

    dialog?.let { d ->
        Dialog(onDismissRequest = { dialog = null }) {
            Column(
                Modifier.widthIn(max = 420.dp).fillMaxWidth().clip(RoundedCornerShape(Nb.R24)).background(Nb.Bg).padding(16.dp),
                verticalArrangement = Arrangement.spacedBy(8.dp),
            ) {
                Text(d.title, style = ui(Nb.T16, 600), modifier = Modifier.padding(start = 4.dp, bottom = 4.dp))
                d.options.forEach { o ->
                    val sel = o.key == d.selected(s)
                    SelectCard(sel, {
                        vm.updateSettings { d.pick(it, o.key) }
                        dialog = null
                    }) {
                        Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(3.dp)) {
                            Text(o.label, style = ui(Nb.T15, 500))
                            Text(o.description, style = ui(Nb.T12, 400, Nb.Text3).copy(lineHeight = Nb.T12 * 1.4))
                        }
                        if (sel) NbIcon(NbIcons.CheckCircle, 22.dp, Nb.Accent)
                    }
                }
            }
        }
    }
}
