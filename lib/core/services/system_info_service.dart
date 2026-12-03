import 'dart:async';
import 'package:flutter/services.dart';

class SystemInfo {
  final int batteryLevel;
  final bool isCharging;

  const SystemInfo({
    this.batteryLevel = -1,
    this.isCharging = false,
  });

  bool get hasBattery => batteryLevel >= 0;

  static const empty = SystemInfo();

  factory SystemInfo.fromMap(Map<dynamic, dynamic> map) {
    return SystemInfo(
      batteryLevel: map['batteryLevel'] as int? ?? -1,
      isCharging: map['isCharging'] as bool? ?? false,
    );
  }
}

class SystemInfoService {
  static const _channel = MethodChannel('com.avero.avero/system');
  static const _eventChannel = EventChannel('com.avero.avero/system_events');

  StreamSubscription? _subscription;
  final _controller = StreamController<SystemInfo>.broadcast();

  Stream<SystemInfo> get systemInfoStream => _controller.stream;

  void start() {
    _fetchBattery();
    _subscription = _eventChannel.receiveBroadcastStream().listen(
      (event) {
        if (event is Map) {
          _controller.add(SystemInfo.fromMap(event));
        }
      },
      onError: (_) {},
    );

    // Poll battery every 60 seconds as fallback
    Timer.periodic(const Duration(seconds: 60), (_) => _fetchBattery());
  }

  Future<void> _fetchBattery() async {
    try {
      final result = await _channel.invokeMethod<Map>('getBatteryInfo');
      if (result != null) {
        _controller.add(SystemInfo.fromMap(result));
      }
    } catch (_) {}
  }

  void stop() {
    _subscription?.cancel();
    _subscription = null;
  }

  void dispose() {
    stop();
    _controller.close();
  }
}
