package com.discipline.os

import android.app.Activity
import android.os.Bundle
import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import android.os.Handler
import android.os.Looper

class LockActivity : Activity() {
    private var gateLaunched = false
    private val handler = Handler(Looper.getMainLooper())

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Keep this activity alive to prevent bypass; launch gate once
        maybeLaunchGate()
    }

    override fun onResume() {
        super.onResume()
        // If still not whitelisted, ensure gate is showing; else close
        val pkg = intent?.getStringExtra("pkg") ?: return
        val wl = com.example.focus_application.WhitelistStore(this)
        val now = System.currentTimeMillis()
        val expiry = wl.getExpiry(pkg)
        if (expiry > now) {
            finish()
        } else {
            maybeLaunchGate()
            // recheck periodically
            handler.postDelayed({ onResume() }, 500)
        }
    }

    private fun maybeLaunchGate() {
        if (gateLaunched) return
        val pkg = intent?.getStringExtra("pkg")
        val route = "/gate?app=${pkg ?: "unknown"}"
        val flutterIntent = FlutterActivity
            .withNewEngine()
            .initialRoute(route)
            .build(this)
        startActivity(flutterIntent)
        gateLaunched = true
    }

    override fun onBackPressed() {
        // Block back to prevent bypass
    }
}
