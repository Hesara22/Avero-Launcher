import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class WeatherInfo {
  final double temperature;
  final String condition;
  final int weatherCode;
  final String location;
  final int humidity;
  final double windSpeed;

  const WeatherInfo({
    required this.temperature,
    required this.condition,
    required this.weatherCode,
    required this.location,
    this.humidity = 0,
    this.windSpeed = 0,
  });

  static const empty = WeatherInfo(
    temperature: 0,
    condition: '',
    weatherCode: -1,
    location: '',
  );

  bool get hasData => condition.isNotEmpty;

  IconData get weatherIcon {
    final hour = DateTime.now().hour;
    final isNight = hour < 6 || hour >= 18;

    if (weatherCode == 0) return isNight ? Icons.nightlight_round : Icons.wb_sunny;
    if (weatherCode <= 3) return Icons.cloud;
    if (weatherCode <= 49) return Icons.foggy;
    if (weatherCode <= 69) return Icons.water_drop;
    if (weatherCode <= 79) return Icons.ac_unit;
    if (weatherCode <= 82) return Icons.grain;
    if (weatherCode <= 99) return Icons.flash_on;
    return Icons.thermostat;
  }

  String get temperatureDisplay => '${temperature.round()}°C';
}

class WeatherService {
  // Open-Meteo API — free, no API key needed
  final _weatherController = StreamController<WeatherInfo>.broadcast();
  Timer? _refreshTimer;
  final _client = HttpClient();

  Stream<WeatherInfo> get weatherStream => _weatherController.stream;

  Future<void> start() async {
    await _fetchWeather();
    _refreshTimer = Timer.periodic(
      const Duration(minutes: 15),
      (_) => _fetchWeather(),
    );
  }

  Future<void> _fetchWeather() async {
    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 10),
        ),
      );

      final lat = position.latitude;
      final lon = position.longitude;

      // Fetch weather
      final weatherUri = Uri.parse(
        'https://api.open-meteo.com/v1/forecast'
        '?latitude=$lat&longitude=$lon'
        '&current=temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m'
        '&timezone=auto',
      );
      final weatherData = await _getJson(weatherUri);
      if (weatherData == null) return;

      final current = weatherData['current'];
      final code = current['weather_code'] as int;

      // Reverse geocode for location name
      String locationName = '';
      try {
        final geoUri = Uri.parse(
          'https://geocoding-api.open-meteo.com/v1/reverse'
          '?latitude=$lat&longitude=$lon&count=1',
        );
        final geoData = await _getJson(geoUri);
        if (geoData != null &&
            geoData['results'] != null &&
            (geoData['results'] as List).isNotEmpty) {
          locationName = geoData['results'][0]['name'] ?? '';
        }
      } catch (_) {}

      _weatherController.add(WeatherInfo(
        temperature: (current['temperature_2m'] as num).toDouble(),
        condition: _codeToCondition(code),
        weatherCode: code,
        location: locationName,
        humidity: (current['relative_humidity_2m'] as num).toInt(),
        windSpeed: (current['wind_speed_10m'] as num).toDouble(),
      ));
    } catch (_) {
      // Weather is non-critical, fail silently
    }
  }

  Future<Map<String, dynamic>?> _getJson(Uri uri) async {
    try {
      final request = await _client.getUrl(uri);
      final response = await request.close();
      if (response.statusCode == 200) {
        final body = await response.transform(utf8.decoder).join();
        return jsonDecode(body) as Map<String, dynamic>;
      }
    } catch (_) {}
    return null;
  }

  String _codeToCondition(int code) {
    if (code == 0) return 'Clear';
    if (code <= 3) return 'Cloudy';
    if (code <= 49) return 'Foggy';
    if (code <= 59) return 'Drizzle';
    if (code <= 69) return 'Rain';
    if (code <= 79) return 'Snow';
    if (code <= 82) return 'Showers';
    if (code <= 86) return 'Snow';
    if (code <= 99) return 'Storm';
    return '';
  }

  void dispose() {
    _refreshTimer?.cancel();
    _weatherController.close();
    _client.close();
  }
}
