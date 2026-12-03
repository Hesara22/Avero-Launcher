package com.avero.avero

import android.content.ComponentName
import android.content.Intent
import android.media.session.MediaController
import android.media.session.MediaSessionManager
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.view.KeyEvent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val MUSIC_CHANNEL = "com.avero.avero/music"
    private val MUSIC_EVENT_CHANNEL = "com.avero.avero/music_events"

    private var musicEventSink: EventChannel.EventSink? = null
    private var activeController: MediaController? = null
    private var sessionListener: MediaSessionManager.OnActiveSessionsChangedListener? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Music method channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, MUSIC_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "play" -> {
                        activeController?.transportControls?.play()
                        result.success(null)
                    }
                    "pause" -> {
                        activeController?.transportControls?.pause()
                        result.success(null)
                    }
                    "next" -> {
                        activeController?.transportControls?.skipToNext()
                        result.success(null)
                    }
                    "previous" -> {
                        activeController?.transportControls?.skipToPrevious()
                        result.success(null)
                    }
                    "hasNotificationAccess" -> {
                        result.success(hasNotificationAccess())
                    }
                    "openNotificationAccessSettings" -> {
                        startActivity(Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS))
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }

        // Music event channel (stream updates to Flutter)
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

            // Check for currently active sessions
            val controllers = manager.getActiveSessions(cn)
            if (controllers.isNotEmpty()) {
                attachToController(controllers[0])
            }
        } catch (e: Exception) {
            // Notification access might not be granted yet
        }
    }

    private fun attachToController(controller: MediaController) {
        activeController = controller
        sendMusicUpdate(controller)

        controller.registerCallback(object : MediaController.Callback() {
            override fun onPlaybackStateChanged(state: android.media.session.PlaybackState?) {
                sendMusicUpdate(controller)
            }

            override fun onMetadataChanged(metadata: android.media.MediaMetadata?) {
                sendMusicUpdate(controller)
            }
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
            data["title"] = null
            data["artist"] = null
            data["album"] = null
            data["isPlaying"] = false
            data["duration"] = null
            data["position"] = null
        }

        runOnUiThread {
            musicEventSink?.success(data)
        }
    }

    private fun stopListeningToMusic() {
        try {
            val manager = getSystemService(MEDIA_SESSION_SERVICE) as MediaSessionManager
            sessionListener?.let { manager.removeOnActiveSessionsChangedListener(it) }
        } catch (_: Exception) {}
        sessionListener = null
        activeController = null
    }

    // Prevent back button from closing the launcher
    @Deprecated("Deprecated in Java")
    override fun onBackPressed() {
        // Do nothing - this is a launcher, back should not exit
    }

    override fun onDestroy() {
        stopListeningToMusic()
        super.onDestroy()
    }
}
