import 'dart:async';
import 'package:geolocator/geolocator.dart';
import '../constants/app_constants.dart';

class SpeedService {
  StreamSubscription<Position>? _positionSubscription;
  final _speedController = StreamController<double>.broadcast();
  final List<double> _speedBuffer = [];
  bool _isActive = false;

  Stream<double> get speedStream => _speedController.stream;
  bool get isActive => _isActive;

  Future<bool> requestPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return false;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return false;
    }
    if (permission == LocationPermission.deniedForever) return false;

    return true;
  }

  Future<void> start() async {
    if (_isActive) return;

    final hasPermission = await requestPermission();
    if (!hasPermission) {
      _speedController.add(0);
      return;
    }

    _isActive = true;
    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: AndroidSettings(
        accuracy: LocationAccuracy.high,
        intervalDuration: Duration(
          milliseconds: AppConstants.gpsUpdateIntervalMs,
        ),
        forceLocationManager: false,
      ),
    ).listen((position) {
      // speed is in m/s, convert to km/h
      double speedKmh = (position.speed * 3.6);
      if (speedKmh < AppConstants.stationaryThreshold) {
        speedKmh = 0;
      }

      // Smoothing with rolling average
      _speedBuffer.add(speedKmh);
      if (_speedBuffer.length > AppConstants.speedSmoothingWindow) {
        _speedBuffer.removeAt(0);
      }

      final smoothedSpeed =
          _speedBuffer.reduce((a, b) => a + b) / _speedBuffer.length;
      _speedController.add(smoothedSpeed);
    });
  }

  void stop() {
    _isActive = false;
    _positionSubscription?.cancel();
    _positionSubscription = null;
    _speedBuffer.clear();
  }

  void dispose() {
    stop();
    _speedController.close();
  }
}
