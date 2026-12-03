package com.avero.avero

import android.app.Notification
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import io.flutter.plugin.common.EventChannel

class MusicNotificationListener : NotificationListenerService() {

    companion object {
        var navEventSink: EventChannel.EventSink? = null

        private val NAV_PACKAGES = setOf(
            "com.google.android.apps.maps",
            "com.waze",
        )
    }

    override fun onNotificationPosted(sbn: StatusBarNotification?) {
        if (sbn == null) return

        val packageName = sbn.packageName
        if (packageName in NAV_PACKAGES) {
            parseNavigationNotification(sbn)
        }
    }

    override fun onNotificationRemoved(sbn: StatusBarNotification?) {
        if (sbn == null) return

        val packageName = sbn.packageName
        if (packageName in NAV_PACKAGES) {
            // Navigation ended
            val data = HashMap<String, Any?>()
            data["nextTurn"] = null
            data["distance"] = null
            data["eta"] = null
            data["road"] = null
            data["source"] = null
            navEventSink?.success(data)
        }
    }

    private fun parseNavigationNotification(sbn: StatusBarNotification) {
        try {
            val notification = sbn.notification
            val extras = notification.extras

            val title = extras.getCharSequence(Notification.EXTRA_TITLE)?.toString()
            val text = extras.getCharSequence(Notification.EXTRA_TEXT)?.toString()
            val subText = extras.getCharSequence(Notification.EXTRA_SUB_TEXT)?.toString()

            if (title == null && text == null) return

            val source = when (sbn.packageName) {
                "com.google.android.apps.maps" -> "google_maps"
                "com.waze" -> "waze"
                else -> "unknown"
            }

            val data = HashMap<String, Any?>()
            data["nextTurn"] = title
            data["distance"] = text
            data["eta"] = subText
            data["road"] = null
            data["source"] = source

            navEventSink?.success(data)
        } catch (_: Exception) {}
    }
}
