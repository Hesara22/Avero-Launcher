package com.avero.avero

import android.content.ComponentName
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.drawable.BitmapDrawable
import android.media.session.MediaController
import android.media.session.MediaSessionManager
import android.os.BatteryManager
import android.os.Bundle
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream

class MainActivity : FlutterActivity() {

    private val MUSIC_CHANNEL = "com.avero.avero/music"
    private val MUSIC_EVENT_CHANNEL = "com.avero.avero/music_events"
    private val NAV_EVENT_CHANNEL = "com.avero.avero/navigation_events"
    private val SYSTEM_CHANNEL = "com.avero.avero/system"
    private val SYSTEM_EVENT_CHANNEL = "com.avero.avero/system_events"
    private val APPS_CHANNEL = "com.avero.avero/apps"

    private var musicEventSink: EventChannel.EventSink? = null
    private var navEventSink: EventChannel.EventSink? = null
    private var activeController: MediaController? = null
    private var sessionListener: MediaSessionManager.OnActiveSessionsChangedListener? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        setupMusicChannel(flutterEngine)
        setupNavigationChannel(flutterEngine)
        setupSystemChannel(flutterEngine)
        setupAppsChannel(flutterEngine)
    }

    // ==================== MUSIC ====================

    private fun setupMusicChannel(flutterEngine: FlutterEngine) {
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, MUSIC_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "play" -> { activeController?.transportControls?.play(); result.success(null) }
                    "pause" -> { activeController?.transportControls?.pause(); result.success(null) }
                    "next" -> { activeController?.transportControls?.skipToNext(); result.success(null) }
                    "previous" -> { activeController?.transportControls?.skipToPrevious(); result.success(null) }
                    "hasNotificationAccess" -> result.success(hasNotificationAccess())
                    "openNotificationAccessSettings" -> {
                        startActivity(Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS))
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }

        EventChannel(flutterEngine.dartExecutor.binaryMessenger, MUSIC_EVENT_CHANNEL)
            .setStreamHandler(object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    musicEventSink = events
                    startListeningToMusic()
                }
                override fun onCancel(arguments: Any?) {
                    musicEventSink = null
                    stopListeningToMusic()
                }
            })
    }

    private fun hasNotificationAccess(): Boolean {
        val cn = ComponentName(this, MusicNotificationListener::class.java)
        val flat = Settings.Secure.getString(contentResolver, "enabled_notification_listeners")
        return flat != null && flat.contains(cn.flattenToString())
    }

    private fun startListeningToMusic() {
        if (!hasNotificationAccess()) return
        try {
            val manager = getSystemService(MEDIA_SESSION_SERVICE) as MediaSessionManager
            val cn = ComponentName(this, MusicNotificationListener::class.java)
            sessionListener = MediaSessionManager.OnActiveSessionsChangedListener { controllers ->
                if (controllers != null && controllers.isNotEmpty()) {
                    attachToController(controllers[0])
                } else {
                    sendMusicUpdate(null)
                }
            }
            manager.addOnActiveSessionsChangedListener(sessionListener!!, cn)
            val controllers = manager.getActiveSessions(cn)
            if (controllers.isNotEmpty()) attachToController(controllers[0])
        } catch (_: Exception) {}
    }

    private fun attachToController(controller: MediaController) {
        activeController = controller
        sendMusicUpdate(controller)
        controller.registerCallback(object : MediaController.Callback() {
            override fun onPlaybackStateChanged(state: android.media.session.PlaybackState?) = sendMusicUpdate(controller)
            override fun onMetadataChanged(metadata: android.media.MediaMetadata?) = sendMusicUpdate(controller)
        })
    }

    private fun sendMusicUpdate(controller: MediaController?) {
        val data = HashMap<String, Any?>()
        if (controller != null) {
            val metadata = controller.metadata
            val playbackState = controller.playbackState
            data["title"] = metadata?.getString(android.media.MediaMetadata.METADATA_KEY_TITLE)
            data["artist"] = metadata?.getString(android.media.MediaMetadata.METADATA_KEY_ARTIST)
            data["album"] = metadata?.getString(android.media.MediaMetadata.METADATA_KEY_ALBUM)
            data["isPlaying"] = playbackState?.state == android.media.session.PlaybackState.STATE_PLAYING
            data["duration"] = metadata?.getLong(android.media.MediaMetadata.METADATA_KEY_DURATION)?.toInt()
            data["position"] = playbackState?.position?.toInt()
        } else {
            data["title"] = null; data["artist"] = null; data["album"] = null
            data["isPlaying"] = false; data["duration"] = null; data["position"] = null
        }
        runOnUiThread { musicEventSink?.success(data) }
    }

    private fun stopListeningToMusic() {
        try {
            val manager = getSystemService(MEDIA_SESSION_SERVICE) as MediaSessionManager
            sessionListener?.let { manager.removeOnActiveSessionsChangedListener(it) }
        } catch (_: Exception) {}
        sessionListener = null; activeController = null
    }

    // ==================== NAVIGATION ====================

    private fun setupNavigationChannel(flutterEngine: FlutterEngine) {
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, NAV_EVENT_CHANNEL)
            .setStreamHandler(object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    navEventSink = events
                    MusicNotificationListener.navEventSink = events
                }
                override fun onCancel(arguments: Any?) {
                    navEventSink = null
                    MusicNotificationListener.navEventSink = null
                }
            })
    }

    // ==================== SYSTEM (Battery) ====================

    private fun setupSystemChannel(flutterEngine: FlutterEngine) {
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, SYSTEM_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getBatteryInfo" -> {
                        val batteryStatus = registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
                        val level = batteryStatus?.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) ?: -1
                        val scale = batteryStatus?.getIntExtra(BatteryManager.EXTRA_SCALE, -1) ?: -1
                        val status = batteryStatus?.getIntExtra(BatteryManager.EXTRA_STATUS, -1) ?: -1
                        val pct = if (level >= 0 && scale > 0) (level * 100) / scale else -1
                        val charging = status == BatteryManager.BATTERY_STATUS_CHARGING || status == BatteryManager.BATTERY_STATUS_FULL

                        result.success(hashMapOf("batteryLevel" to pct, "isCharging" to charging))
                    }
                    else -> result.notImplemented()
                }
            }
    }

    // ==================== APPS ====================

    private fun setupAppsChannel(flutterEngine: FlutterEngine) {
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, APPS_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getInstalledApps" -> {
                        val pm = packageManager
                        val intent = Intent(Intent.ACTION_MAIN, null).apply {
                            addCategory(Intent.CATEGORY_LAUNCHER)
                        }
                        val apps = pm.queryIntentActivities(intent, 0).map { resolveInfo ->
                            val appInfo = resolveInfo.activityInfo.applicationInfo
                            val label = pm.getApplicationLabel(appInfo).toString()
                            val packageName = appInfo.packageName

                            // Get icon as bytes
                            var iconBytes: ByteArray? = null
                            try {
                                val drawable = pm.getApplicationIcon(packageName)
                                val bitmap = if (drawable is BitmapDrawable) {
                                    drawable.bitmap
                                } else {
                                    val bmp = Bitmap.createBitmap(48, 48, Bitmap.Config.ARGB_8888)
                                    val canvas = Canvas(bmp)
                                    drawable.setBounds(0, 0, 48, 48)
                                    drawable.draw(canvas)
                                    bmp
                                }
                                val stream = ByteArrayOutputStream()
                                bitmap.compress(Bitmap.CompressFormat.PNG, 100, stream)
                                iconBytes = stream.toByteArray()
                            } catch (_: Exception) {}

                            hashMapOf(
                                "packageName" to packageName,
                                "label" to label,
                                "icon" to iconBytes
                            )
                        }
                        // Filter out our own app
                        val filtered = apps.filter { it["packageName"] != "com.avero.avero" }
                        result.success(filtered)
                    }
                    "launchApp" -> {
                        val packageName = call.argument<String>("packageName")
                        if (packageName != null) {
                            val launchIntent = packageManager.getLaunchIntentForPackage(packageName)
                            if (launchIntent != null) {
                                startActivity(launchIntent)
                                result.success(true)
                            } else {
                                result.success(false)
                            }
                        } else {
                            result.error("INVALID", "Package name required", null)
                        }
                    }
                    "openAndroidSettings" -> {
                        startActivity(Intent(Settings.ACTION_SETTINGS))
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    @Deprecated("Deprecated in Java")
    override fun onBackPressed() {
        // Launcher — back should not exit
    }

    override fun onDestroy() {
        stopListeningToMusic()
        super.onDestroy()
    }
}
