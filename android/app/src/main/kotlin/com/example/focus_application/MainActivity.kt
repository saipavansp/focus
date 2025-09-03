package com.example.focus_application

import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.app.usage.UsageStatsManager
import android.app.usage.UsageStats
import android.content.Context

class MainActivity: FlutterActivity() {
    private val channelName = "com.discipline.os/lock"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName).setMethodCallHandler { call, result ->
            when (call.method) {
                "requestPermissions" -> {
                    // For demo: handled by service/activities; return true
                    result.success(true)
                }
                "setGuardedApps" -> {
                    val list = call.arguments as? List<*>
                    val pkgs = list?.filterIsInstance<String>() ?: emptyList()
                    GuardedAppsStore.setAll(pkgs)
                    result.success(null)
                }
                "liftForMinutes" -> {
                    val args = call.arguments as? Map<*, *>
                    val id = args?.get("id") as? String ?: ""
                    val minutes = (args?.get("minutes") as? Int) ?: 15
                    val store = WhitelistStore(this)
                    val expiry = System.currentTimeMillis() + minutes * 60 * 1000
                    store.setExpiry(id, expiry.toLong())
                    result.success(null)
                }
                "isPlatformReady" -> {
                    result.success(true)
                }
                "getScreenTime" -> {
                    val pkg = call.arguments as? String ?: ""
                    val usm = getSystemService(Context.USAGE_STATS_SERVICE) as UsageStatsManager
                    val end = System.currentTimeMillis()
                    val start = end - 24L * 60L * 60L * 1000L
                    val stats = usm.queryUsageStats(UsageStatsManager.INTERVAL_DAILY, start, end)
                    val total = stats?.filter { it.packageName == pkg }?.sumOf { it.totalTimeInForeground } ?: 0L
                    result.success(total)
                }
                else -> result.notImplemented()
            }
        }
    }
}
