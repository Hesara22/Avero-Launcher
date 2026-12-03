import 'dart:async';
import 'package:flutter/services.dart';

class MusicInfo {
  final String? title;
  final String? artist;
  final String? album;
  final bool isPlaying;
  final int? duration;
  final int? position;

  const MusicInfo({
    this.title,
    this.artist,
    this.album,
    this.isPlaying = false,
    this.duration,
    this.position,
  });

  bool get hasTrack => title != null && title!.isNotEmpty;

  static const empty = MusicInfo();

  factory MusicInfo.fromMap(Map<dynamic, dynamic> map) {
    return MusicInfo(
      title: map['title'] as String?,
      artist: map['artist'] as String?,
      album: map['album'] as String?,
      isPlaying: map['isPlaying'] as bool? ?? false,
      duration: map['duration'] as int?,
      position: map['position'] as int?,
    );
  }
}

class MusicService {
  static const _channel = MethodChannel('com.avero.avero/music');
  static const _eventChannel = EventChannel('com.avero.avero/music_events');

  StreamSubscription? _subscription;
  final _musicController = StreamController<MusicInfo>.broadcast();

  Stream<MusicInfo> get musicStream => _musicController.stream;

  void start() {
    _subscription = _eventChannel.receiveBroadcastStream().listen(
      (event) {
        if (event is Map) {
          _musicController.add(MusicInfo.fromMap(event));
        }
      },
      onError: (_) {
        _musicController.add(MusicInfo.empty);
      },
    );
  }

  Future<void> play() async {
    await _channel.invokeMethod('play');
  }

  Future<void> pause() async {
    await _channel.invokeMethod('pause');
  }

  Future<void> next() async {
    await _channel.invokeMethod('next');
  }

  Future<void> previous() async {
    await _channel.invokeMethod('previous');
  }

  Future<bool> hasNotificationAccess() async {
    final result = await _channel.invokeMethod<bool>('hasNotificationAccess');
    return result ?? false;
  }

  Future<void> openNotificationAccessSettings() async {
    await _channel.invokeMethod('openNotificationAccessSettings');
  }

  void stop() {
    _subscription?.cancel();
    _subscription = null;
  }

  void dispose() {
    stop();
    _musicController.close();
  }
}
