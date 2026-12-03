class AppConstants {
  AppConstants._();

  static const String appName = 'Avero';
  static const String appVersion = '1.0.0';

  // Head unit screen targets
  static const double minScreenWidth = 1024;
  static const double minScreenHeight = 600;

  // Touch targets (safe for in-car use)
  static const double minTouchTarget = 56.0;

  // Speed
  static const double stationaryThreshold = 2.0; // km/h
  static const int speedSmoothingWindow = 3; // rolling average samples
  static const int gpsUpdateIntervalMs = 1000;

  // Supabase
  static const String supabaseUrl = 'YOUR_SUPABASE_URL';
  static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';
}
