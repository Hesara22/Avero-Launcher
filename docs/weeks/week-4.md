# Week 4 — Music Integration

## Goal
Integrate with Android's MediaSession API to show and control music from any music app.

## Tasks

### Day 1-2: Android Platform Channel for MediaSession
- [ ] Create Kotlin `MusicService` on Android side:
  - Use `MediaSessionManager` to listen for active sessions
  - Register `NotificationListenerService` (required for reading other apps' media)
  - Extract: track title, artist, album name, album art, playback state, duration, position
  - Send updates to Flutter via `EventChannel` (stream)
- [ ] Create Kotlin media control methods via `MethodChannel`:
  - `play()`, `pause()`, `next()`, `previous()`
  - `seekTo(position)`
- [ ] Handle the notification listener permission flow:
  - Check if permission granted
  - Prompt user to enable in Android settings if not
  - Guide user through the settings screen

### Day 3-4: Flutter Music Provider & UI
- [ ] Create `MusicProvider` (Riverpod):
  - Current track info (title, artist, album art)
  - Playback state (playing, paused, stopped, none)
  - Stream updates from platform channel
- [ ] Build `MusicBarWidget` (bottom dock):
  - Album art thumbnail (left)
  - Track title + artist (center, scrolling text if too long)
  - Play/pause button (right)
  - Next/previous buttons
  - Minimal, non-distracting design
- [ ] Touch targets: large enough for safe in-car use (56dp minimum)
- [ ] Handle "no music playing" state gracefully

### Day 5-6: Music Polish
- [ ] Album art integration:
  - Display album art as background blur behind the music bar (subtle)
  - Fallback icon when no album art available
- [ ] Test with popular apps:
  - Spotify
  - YouTube Music
  - Default Android music player
  - FM radio apps (if they expose MediaSession)
- [ ] Handle edge cases:
  - App playing music gets killed
  - Multiple media sessions active (pick most recent)
  - Bluetooth audio source changes

### Day 7: Integration Testing
- [ ] Test full flow: launcher starts → car displayed → speed working → music playing
- [ ] Test on actual head unit if available (or Android tablet in landscape)
- [ ] Fix any layout issues or performance problems
- [ ] Ensure smooth 60fps rendering with all features active

## Deliverable
Music bar shows currently playing track from any music app with play/pause/skip controls, fully integrated into the dashboard.
