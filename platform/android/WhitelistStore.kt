package com.discipline.os

import android.content.Context

class WhitelistStore(private val ctx: Context) {
    private val prefs = ctx.getSharedPreferences("discipline_whitelist", Context.MODE_PRIVATE)
    fun setExpiry(pkg: String, epochMs: Long) { prefs.edit().putLong(pkg, epochMs).apply() }
    fun getExpiry(pkg: String): Long = prefs.getLong(pkg, 0)
}
