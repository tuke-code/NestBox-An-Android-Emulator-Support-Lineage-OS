package app.nestbox.ui.screens

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.core.tween
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.slideInHorizontally
import androidx.compose.animation.slideOutHorizontally
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectHorizontalDragGestures
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxScope
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.systemBarsPadding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.systemGestureExclusion
import androidx.compose.foundation.text.selection.SelectionContainer
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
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
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import app.nestbox.R
import app.nestbox.ui.components.NbIcon
import app.nestbox.ui.components.NbIcons
import app.nestbox.ui.theme.Nb
import app.nestbox.ui.theme.mono
import app.nestbox.ui.theme.ui

/** Edge handle of the in-viewport smart sidebar (VOS-style floating handle). */
@Composable
fun BoxScope.SmartSidebarHandle(visible: Boolean, onOpen: () -> Unit) {
    AnimatedVisibility(
        visible = visible,
        enter = fadeIn(tween(150)),
        exit = fadeOut(tween(120)),
        modifier = Modifier.align(Alignment.CenterEnd).padding(end = 2.dp),
    ) {
        Box(
            modifier = Modifier
                .width(28.dp)
                .height(96.dp)
                .systemGestureExclusion()
                .pointerInput(Unit) {
                    detectHorizontalDragGestures { _, dragAmount ->
                        if (dragAmount < -12f) onOpen()
                    }
                }
                .clickable { onOpen() },
            contentAlignment = Alignment.CenterEnd,
        ) {
            Box(
                modifier = Modifier
                    .width(5.dp)
                    .height(68.dp)
                    .clip(CircleShape)
                    .background(Color(0xAAFFFFFF)),
            )
        }
    }
}

/** Right-side drawer with the smart sidebar actions, styled after the ConcordeOS Oxygen sidebar. */
@Composable
fun BoxScope.SmartSidebarDrawer(
    visible: Boolean,
    fpsHud: Boolean,
    onClose: () -> Unit,
    onScreenshot: () -> Unit,
    onToggleFps: () -> Unit,
    onHome: () -> Unit,
    onDiagnostics: () -> Unit,
    onExit: () -> Unit,
    onSharedFolder: () -> Unit,
) {
    if (visible) {
        Box(
            modifier = Modifier
                .fillMaxSize()
                .background(Color.Black.copy(alpha = 0.28f))
                .clickable(
                    interactionSource = remember { MutableInteractionSource() },
                    indication = null,
                    onClick = onClose,
                ),
        )
    }
    AnimatedVisibility(
        visible = visible,
        enter = slideInHorizontally(animationSpec = tween(260)) { it } + fadeIn(tween(160)),
        exit = slideOutHorizontally(animationSpec = tween(220)) { it } + fadeOut(tween(120)),
        modifier = Modifier
            .align(Alignment.CenterEnd)
            .systemBarsPadding()
            .padding(end = 12.dp, top = 16.dp, bottom = 16.dp),
    ) {
        Column(
            modifier = Modifier
                .width(248.dp)
                .clip(RoundedCornerShape(24.dp))
                .background(Color(0xE6151519))
                .padding(PaddingValues(14.dp))
                .verticalScroll(rememberScrollState()),
            verticalArrangement = Arrangement.spacedBy(10.dp),
        ) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically,
            ) {
                Text(
                    text = stringResource(R.string.sidebar_title),
                    style = ui(Nb.T15, 600, Color(0xFFF5F5F7)),
                    modifier = Modifier.weight(1f),
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis,
                )
                Box(
                    modifier = Modifier
                        .size(36.dp)
                        .clip(CircleShape)
                        .clickable(onClick = onClose),
                    contentAlignment = Alignment.Center,
                ) {
                    NbIcon(NbIcons.Close, 20.dp, Nb.Text2)
                }
            }
            SidebarActionRow(
                icon = NbIcons.Camera,
                title = stringResource(R.string.sidebar_action_screenshot),
                subtitle = stringResource(R.string.sidebar_action_screenshot_sub),
                accent = Nb.Accent,
                onClick = { onClose(); onScreenshot() },
            )
            SidebarActionRow(
                icon = NbIcons.Speed,
                title = stringResource(R.string.sidebar_action_fps),
                subtitle = stringResource(R.string.sidebar_action_fps_sub),
                accent = Nb.Green,
                trailing = if (fpsHud) "ON" else "OFF",
                onClick = { onClose(); onToggleFps() },
            )
            SidebarActionRow(
                icon = NbIcons.Home,
                title = stringResource(R.string.sidebar_action_home),
                subtitle = stringResource(R.string.sidebar_action_home_sub),
                accent = Nb.Amber,
                onClick = { onClose(); onHome() },
            )
            SidebarActionRow(
                icon = NbIcons.Bug,
                title = stringResource(R.string.sidebar_action_diag),
                subtitle = stringResource(R.string.sidebar_action_diag_sub),
                accent = Nb.Accent,
                onClick = { onClose(); onDiagnostics() },
            )
            SidebarActionRow(
                icon = NbIcons.Transfer,
                title = stringResource(R.string.sidebar_action_files),
                subtitle = stringResource(R.string.sidebar_action_files_sub),
                accent = Nb.Green,
                onClick = { onClose(); onSharedFolder() },
            )
            SidebarActionRow(
                icon = NbIcons.Back,
                title = stringResource(R.string.sidebar_action_back),
                subtitle = stringResource(R.string.sidebar_action_back_sub),
                accent = Nb.Red,
                onClick = { onClose(); onExit() },
            )
        }
    }
}

@Composable
private fun SidebarActionRow(
    icon: ImageVector,
    title: String,
    subtitle: String,
    accent: Color,
    trailing: String? = null,
    onClick: () -> Unit,
) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(18.dp))
            .background(Color(0xFF1D1E24))
            .clickable(onClick = onClick)
            .padding(horizontal = 12.dp, vertical = 11.dp),
        verticalAlignment = Alignment.CenterVertically,
        horizontalArrangement = Arrangement.spacedBy(12.dp),
    ) {
        Box(
            modifier = Modifier.size(36.dp).clip(CircleShape).background(accent.copy(alpha = 0.18f)),
            contentAlignment = Alignment.Center,
        ) {
            NbIcon(icon, 18.dp, accent)
        }
        Column(modifier = Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(2.dp)) {
            Text(title, style = ui(Nb.T13_5, 500, Color(0xFFF2F2F5)), maxLines = 1, overflow = TextOverflow.Ellipsis)
            Text(subtitle, style = ui(Nb.T11, 400, Nb.Text3), maxLines = 1, overflow = TextOverflow.Ellipsis)
        }
        if (trailing != null) {
            Text(trailing, style = mono(Nb.T10_5, 500, if (trailing == "ON") Nb.Green else Nb.Text4))
        }
    }
}

/** Small FPS readout shown over the guest display when the sidebar's FPS HUD is on. */
@Composable
fun BoxScope.FpsHudOverlay(fps: Int) {
    Box(
        modifier = Modifier
            .align(Alignment.TopStart)
            .systemBarsPadding()
            .padding(start = 12.dp, top = 8.dp)
            .clip(RoundedCornerShape(50))
            .background(Color(0xCC111116))
            .padding(horizontal = 10.dp, vertical = 5.dp),
    ) {
        Text(
            text = if (fps > 0) "FPS $fps" else "FPS —",
            style = mono(Nb.T11, 500, Nb.Green),
        )
    }
}

/** Diagnostics dialog: engine health text plus the guest kernel log tail. */
@Composable
fun GuestDiagnosticsDialog(text: String, loading: Boolean, onDismiss: () -> Unit, onCopy: () -> Unit) {
    AlertDialog(
        onDismissRequest = onDismiss,
        containerColor = Nb.Bg,
        title = { Text(stringResource(R.string.diag_title), style = ui(Nb.T16, 600)) },
        text = {
            if (loading) {
                Text(stringResource(R.string.diag_loading), style = mono(Nb.T11, 400, Nb.Text3))
            } else if (text.isBlank()) {
                Text(stringResource(R.string.diag_empty), style = mono(Nb.T11, 400, Nb.Text3))
            } else {
                SelectionContainer {
                    Text(
                        text = text,
                        style = mono(Nb.T10_5, 400, Nb.Text2).copy(lineHeight = Nb.T10_5 * 1.5),
                        modifier = Modifier.height(380.dp).verticalScroll(rememberScrollState()),
                    )
                }
            }
        },
        confirmButton = {
            TextButton(onClick = onCopy) { Text(stringResource(R.string.diag_copy), color = Nb.Accent) }
        },
        dismissButton = {
            TextButton(onClick = onDismiss) { Text(stringResource(R.string.diag_close), color = Nb.Text2) }
        },
    )
}
