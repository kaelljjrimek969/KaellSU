package dev.kaellsu.manager.ui.theme

import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.runtime.Composable

private val KaellColors = darkColorScheme(
    primary = Lava,
    onPrimary = Obsidian,
    secondary = Ion,
    onSecondary = Obsidian,
    background = Obsidian,
    onBackground = TextMain,
    surface = ObsidianRaised,
    onSurface = TextMain,
    surfaceVariant = Glass,
    onSurfaceVariant = TextMuted,
    error = Danger
)

@Composable
fun KaellSUTheme(content: @Composable () -> Unit) {
    MaterialTheme(
        colorScheme = KaellColors,
        typography = KaellTypography,
        content = content
    )
}
