package com.example.focus_application

import android.content.Context
import java.util.concurrent.ConcurrentHashMap

object GuardedAppsStore {
    private val guarded = ConcurrentHashMap.newKeySet<String>()

    fun setAll(pkgs: List<String>) {
        guarded.clear()
        guarded.addAll(pkgs)
    }

    fun isGuarded(pkg: String): Boolean = guarded.contains(pkg)
}

class WhitelistStore(private val ctx: Context) {
    private val prefs = ctx.getSharedPreferences("discipline_whitelist", Context.MODE_PRIVATE)

    fun setExpiry(pkg: String, epochMs: Long) { prefs.edit().putLong(pkg, epochMs).apply() }
    fun getExpiry(pkg: String): Long = prefs.getLong(pkg, 0)
    fun clear(pkg: String) { prefs.edit().remove(pkg).apply() }
}


