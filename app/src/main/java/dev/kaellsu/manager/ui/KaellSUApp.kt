package dev.kaellsu.manager.ui

import androidx.compose.animation.AnimatedContent
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.outlined.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import dev.kaellsu.manager.ui.theme.*

private enum class Tab(val label: String, val icon: ImageVector) {
    Home("Beranda", Icons.Outlined.Bolt),
    Apps("Aplikasi", Icons.Outlined.Apps),
    Modules("Modul", Icons.Outlined.Extension),
    Settings("Setelan", Icons.Outlined.Tune)
}

@Composable
fun KaellSUApp() {
    var tab by remember { mutableStateOf(Tab.Home) }

    Scaffold(
        containerColor = Obsidian,
        bottomBar = {
            NavigationBar(containerColor = ObsidianRaised, tonalElevation = 0.dp) {
                Tab.entries.forEach { item ->
                    NavigationBarItem(
                        selected = tab == item,
                        onClick = { tab = item },
                        icon = { Icon(item.icon, contentDescription = item.label) },
                        label = { Text(item.label, fontSize = 11.sp) },
                        colors = NavigationBarItemDefaults.colors(
                            selectedIconColor = Obsidian,
                            selectedTextColor = Lava,
                            indicatorColor = Lava,
                            unselectedIconColor = TextMuted,
                            unselectedTextColor = TextMuted
                        )
                    )
                }
            }
        }
    ) { padding ->
        AnimatedContent(
            targetState = tab,
            modifier = Modifier.padding(padding).fillMaxSize(),
            label = "tab"
        ) { current ->
            when (current) {
                Tab.Home -> HomeScreen()
                Tab.Apps -> PlaceholderScreen("Kontrol Aplikasi", "Daftar aplikasi yang meminta akses root akan tampil di sini.", Icons.Outlined.Apps)
                Tab.Modules -> PlaceholderScreen("Ruang Modul", "Pasang, aktifkan, dan kelola modul sistem dengan aman.", Icons.Outlined.Extension)
                Tab.Settings -> PlaceholderScreen("Setelan KaellSU", "Tema, bahasa, pembaruan, dan kebijakan keamanan.", Icons.Outlined.Tune)
            }
        }
    }
}

@Composable
private fun HomeScreen() {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .verticalScroll(rememberScrollState())
            .padding(horizontal = 20.dp, vertical = 24.dp),
        verticalArrangement = Arrangement.spacedBy(18.dp)
    ) {
        Text("KAELL / CORE", style = MaterialTheme.typography.labelSmall, color = Ion)
        Text(
            "Kendali penuh.\nTanpa suara.",
            style = MaterialTheme.typography.displaySmall,
            color = TextMain
        )
        Text(
            "KaellSU adalah antarmuka manajer root dengan tema Obsidian Lava.",
            style = MaterialTheme.typography.bodyMedium,
            color = TextMuted
        )

        StatusCard()
        SectionTitle("Ringkasan")
        Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            MetricCard("AKSES", "12", "aplikasi", Modifier.weight(1f))
            MetricCard("MODUL", "04", "aktif", Modifier.weight(1f))
        }
        SectionTitle("Aktivitas terakhir")
        ActivityRow("com.example.term", "Diizinkan", Ion)
        ActivityRow("id.kael.tweaks", "Ditanya", Lava)
        ActivityRow("com.android.shell", "Ditolak", Danger)
    }
}

@Composable
private fun StatusCard() {
    Box(
        modifier = Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(28.dp))
            .background(
                Brush.linearGradient(
                    listOf(Glass, ObsidianRaised, Color(0xFF1D1410))
                )
            )
            .border(1.dp, Lava.copy(alpha = 0.35f), RoundedCornerShape(28.dp))
            .padding(22.dp)
    ) {
        Column(verticalArrangement = Arrangement.spacedBy(14.dp)) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Box(
                    Modifier.size(10.dp).clip(CircleShape).background(Ion)
                )
                Spacer(Modifier.width(8.dp))
                Text("STATUS ROOT", style = MaterialTheme.typography.labelSmall, color = TextMuted)
                Spacer(Modifier.weight(1f))
                Text("SEHAT", style = MaterialTheme.typography.labelSmall, color = Ion)
            }
            Text("Kaell Core aktif", style = MaterialTheme.typography.headlineSmall, color = TextMain)
            Text(
                "Kernel driver terdeteksi. Akses root dikelola per aplikasi.",
                style = MaterialTheme.typography.bodyMedium,
                color = TextMuted
            )
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                Pill("Kernel 6.1", Ion)
                Pill("arm64-v8a", LavaSoft)
            }
        }
    }
}

@Composable
private fun Pill(text: String, color: Color) {
    Box(
        Modifier
            .clip(RoundedCornerShape(50))
            .background(color.copy(alpha = 0.12f))
            .border(1.dp, color.copy(alpha = 0.25f), RoundedCornerShape(50))
            .padding(horizontal = 10.dp, vertical = 5.dp)
    ) {
        Text(text, style = MaterialTheme.typography.labelSmall, color = color)
    }
}

@Composable
private fun SectionTitle(text: String) {
    Text(text.uppercase(), style = MaterialTheme.typography.labelSmall, color = TextMuted)
}

@Composable
private fun MetricCard(label: String, value: String, unit: String, modifier: Modifier = Modifier) {
    Column(
        modifier
            .clip(RoundedCornerShape(22.dp))
            .background(ObsidianRaised)
            .border(1.dp, Color.White.copy(alpha = 0.06f), RoundedCornerShape(22.dp))
            .padding(16.dp)
    ) {
        Text(label, style = MaterialTheme.typography.labelSmall, color = TextMuted)
        Spacer(Modifier.height(10.dp))
        Row(verticalAlignment = Alignment.Bottom) {
            Text(value, fontSize = 30.sp, fontWeight = FontWeight.Black, color = TextMain)
            Spacer(Modifier.width(5.dp))
            Text(unit, style = MaterialTheme.typography.bodyMedium, color = TextMuted, modifier = Modifier.padding(bottom = 4.dp))
        }
    }
}

@Composable
private fun ActivityRow(pkg: String, status: String, color: Color) {
    Row(
        Modifier
            .fillMaxWidth()
            .clip(RoundedCornerShape(16.dp))
            .background(ObsidianRaised)
            .padding(14.dp),
        verticalAlignment = Alignment.CenterVertically
    ) {
        Icon(Icons.Outlined.Terminal, null, tint = TextMuted, modifier = Modifier.size(20.dp))
        Spacer(Modifier.width(12.dp))
        Text(pkg, fontFamily = FontFamily.Monospace, fontSize = 12.sp, color = TextMain, modifier = Modifier.weight(1f))
        Text(status, style = MaterialTheme.typography.labelSmall, color = color)
    }
}

@Composable
private fun PlaceholderScreen(title: String, body: String, icon: ImageVector) {
    Column(
        Modifier.fillMaxSize().padding(32.dp),
        verticalArrangement = Arrangement.Center,
        horizontalAlignment = Alignment.CenterHorizontally
    ) {
        Box(
            Modifier.size(84.dp).clip(CircleShape).background(Glass),
            contentAlignment = Alignment.Center
        ) {
            Icon(icon, null, tint = Lava, modifier = Modifier.size(38.dp))
        }
        Spacer(Modifier.height(22.dp))
        Text(title, style = MaterialTheme.typography.headlineSmall, color = TextMain)
        Spacer(Modifier.height(8.dp))
        Text(body, style = MaterialTheme.typography.bodyMedium, color = TextMuted)
    }
}
