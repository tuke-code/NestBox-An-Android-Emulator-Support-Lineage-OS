package app.nestbox.ui.components

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp
import app.nestbox.ui.theme.Nb
import app.nestbox.ui.theme.ui
import java.util.Locale

/** Trinity-style FPS HUD ("FPS • frame ms • CPU%"), shared by the floating and in-viewport sidebars. */
@Composable
fun FpsHudChip(fps: Int, cpuPercent: Int) {
    val cpu = cpuPercent.coerceAtLeast(0)
    Row(
        Modifier
            .clip(RoundedCornerShape(14.dp))
            .background(Color(0xCC0D0D11))
            .border(1.dp, Nb.Green.copy(alpha = 0.45f), RoundedCornerShape(14.dp))
            .padding(horizontal = 10.dp, vertical = 6.dp),
        verticalAlignment = Alignment.CenterVertically,
        horizontalArrangement = Arrangement.spacedBy(8.dp),
    ) {
        NbIcon(NbIcons.Speed, 14.dp, Nb.Green)
        val text = when {
            fps > 0 -> String.format(Locale.US, "%d FPS • %.1fms • %d%% CPU", fps, 1000f / fps, cpu)
            fps == 0 -> String.format(Locale.US, "0 FPS • —ms • %d%% CPU", cpu)
            else -> String.format(Locale.US, "正在连接 • %d%% CPU", cpu)
        }
        Text(text, style = ui(Nb.T11, 600, Nb.Green), maxLines = 1)
    }
}
