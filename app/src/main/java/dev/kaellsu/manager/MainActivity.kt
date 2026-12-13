package dev.kaellsu.manager

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import dev.kaellsu.manager.ui.KaellSUApp
import dev.kaellsu.manager.ui.theme.KaellSUTheme

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            KaellSUTheme {
                KaellSUApp()
            }
        }
    }
}
