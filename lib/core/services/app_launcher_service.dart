import 'package:flutter/services.dart';

class InstalledApp {
  final String packageName;
  final String label;
  final Uint8List? icon;

  const InstalledApp({
    required this.packageName,
    required this.label,
    this.icon,
  });
}

class AppLauncherService {
  static const _channel = MethodChannel('com.avero.avero/apps');

  Future<List<InstalledApp>> getInstalledApps() async {
    try {
      final result = await _channel.invokeMethod<List>('getInstalledApps');
      if (result == null) return [];

      return result.map((app) {
        final map = Map<String, dynamic>.from(app as Map);
        return InstalledApp(
          packageName: map['packageName'] as String,
          label: map['label'] as String,
          icon: map['icon'] as Uint8List?,
        );
      }).toList()
        ..sort((a, b) => a.label.toLowerCase().compareTo(b.label.toLowerCase()));
    } catch (_) {
      return [];
    }
  }

  Future<void> launchApp(String packageName) async {
    try {
      await _channel.invokeMethod('launchApp', {'packageName': packageName});
    } catch (_) {}
  }

  Future<void> launchGoogleMaps() async {
    await launchApp('com.google.android.apps.maps');
  }

  Future<void> launchWaze() async {
    await launchApp('com.waze');
  }

  Future<void> launchPhone() async {
    await launchApp('com.android.dialer');
  }

  Future<void> launchSettings() async {
    try {
      await _channel.invokeMethod('openAndroidSettings');
    } catch (_) {}
  }
}
