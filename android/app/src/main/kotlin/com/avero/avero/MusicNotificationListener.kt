package com.avero.avero

import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification

class MusicNotificationListener : NotificationListenerService() {

    override fun onNotificationPosted(sbn: StatusBarNotification?) {
        // Required for notification listener service to work.
        // Actual media session listening is done in MainActivity.
    }

    override fun onNotificationRemoved(sbn: StatusBarNotification?) {
        // Required for notification listener service to work.
    }
}
