import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/services/speed_service.dart';
import '../../../core/services/music_service.dart';
import '../../../core/services/weather_service.dart';
import '../../../core/services/navigation_service.dart';
import '../../../core/services/system_info_service.dart';
import '../../../core/services/app_launcher_service.dart';
import '../../../data/local/preferences_service.dart';
import '../../../data/local/car_data.dart';
import '../../../data/models/car_model.dart';
import '../../../data/models/color_variant.dart';

// SharedPreferences
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Must be overridden in main');
});

final preferencesServiceProvider = Provider<PreferencesService>((ref) {
  return PreferencesService(ref.watch(sharedPreferencesProvider));
});

// Speed
final speedServiceProvider = Provider<SpeedService>((ref) {
  final service = SpeedService();
  ref.onDispose(() => service.dispose());
  return service;
});

final speedStreamProvider = StreamProvider<double>((ref) {
  final service = ref.watch(speedServiceProvider);
  service.start();
  return service.speedStream;
});

// Music
final musicServiceProvider = Provider<MusicService>((ref) {
  final service = MusicService();
  service.start();
  ref.onDispose(() => service.dispose());
  return service;
});

final musicStreamProvider = StreamProvider<MusicInfo>((ref) {
  final service = ref.watch(musicServiceProvider);
  return service.musicStream;
});

// Weather
final weatherServiceProvider = Provider<WeatherService>((ref) {
  final service = WeatherService();
  service.start();
  ref.onDispose(() => service.dispose());
  return service;
});

final weatherStreamProvider = StreamProvider<WeatherInfo>((ref) {
  final service = ref.watch(weatherServiceProvider);
  return service.weatherStream;
});

// Navigation
final navigationServiceProvider = Provider<NavigationService>((ref) {
  final service = NavigationService();
  service.start();
  ref.onDispose(() => service.dispose());
  return service;
});

final navigationStreamProvider = StreamProvider<NavigationInfo>((ref) {
  final service = ref.watch(navigationServiceProvider);
  return service.navigationStream;
});

// System Info (battery, etc.)
final systemInfoServiceProvider = Provider<SystemInfoService>((ref) {
  final service = SystemInfoService();
  service.start();
  ref.onDispose(() => service.dispose());
  return service;
});

final systemInfoStreamProvider = StreamProvider<SystemInfo>((ref) {
  final service = ref.watch(systemInfoServiceProvider);
  return service.systemInfoStream;
});

// App Launcher
final appLauncherServiceProvider = Provider<AppLauncherService>((ref) {
  return AppLauncherService();
});

final installedAppsProvider = FutureProvider<List<InstalledApp>>((ref) {
  final service = ref.watch(appLauncherServiceProvider);
  return service.getInstalledApps();
});

// Selected car
final selectedCarProvider =
    StateNotifierProvider<SelectedCarNotifier, SelectedCarState>((ref) {
  final prefs = ref.watch(preferencesServiceProvider);
  return SelectedCarNotifier(prefs);
});

class SelectedCarState {
  final CarModel? carModel;
  final ColorVariant? colorVariant;

  const SelectedCarState({this.carModel, this.colorVariant});

  bool get hasSelection => carModel != null;
}

class SelectedCarNotifier extends StateNotifier<SelectedCarState> {
  final PreferencesService _prefs;

  SelectedCarNotifier(this._prefs) : super(const SelectedCarState()) {
    _loadSavedSelection();
  }

  void _loadSavedSelection() {
    final modelId = _prefs.selectedCarModelId;
    final colorId = _prefs.selectedColorId;

    if (modelId != null) {
      final model = CarData.getModel(modelId);
      ColorVariant? color;
      if (colorId != null) {
        try {
          color = CarData.colorVariants.firstWhere((c) => c.id == colorId);
        } catch (_) {
          color = CarData.getDefaultColor(modelId);
        }
      } else {
        color = CarData.getDefaultColor(modelId);
      }

      state = SelectedCarState(carModel: model, colorVariant: color);
    }
  }

  Future<void> selectCar(CarModel model, ColorVariant color) async {
    state = SelectedCarState(carModel: model, colorVariant: color);
    await _prefs.setSelectedCarModelId(model.id);
    await _prefs.setSelectedColorId(color.id);
  }

  Future<void> selectColor(ColorVariant color) async {
    state = SelectedCarState(carModel: state.carModel, colorVariant: color);
    await _prefs.setSelectedColorId(color.id);
  }
}

// Theme
final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, String>((ref) {
  final prefs = ref.watch(preferencesServiceProvider);
  return ThemeModeNotifier(prefs);
});

class ThemeModeNotifier extends StateNotifier<String> {
  final PreferencesService _prefs;

  ThemeModeNotifier(this._prefs) : super(_prefs.themeMode);

  Future<void> setMode(String mode) async {
    state = mode;
    await _prefs.setThemeMode(mode);
  }

  bool get isDark {
    if (state == 'auto') {
      final hour = DateTime.now().hour;
      return hour < 6 || hour >= 18;
    }
    return state == 'dark';
  }
}

// Dashboard layout
final dashboardLayoutProvider =
    StateNotifierProvider<DashboardLayoutNotifier, String>((ref) {
  final prefs = ref.watch(preferencesServiceProvider);
  return DashboardLayoutNotifier(prefs);
});

class DashboardLayoutNotifier extends StateNotifier<String> {
  final PreferencesService _prefs;

  DashboardLayoutNotifier(this._prefs) : super(_prefs.dashboardLayout);

  Future<void> setLayout(String layout) async {
    state = layout;
    await _prefs.setDashboardLayout(layout);
  }
}

// Headlights
final headlightsProvider =
    StateNotifierProvider<HeadlightsNotifier, bool>((ref) {
  final prefs = ref.watch(preferencesServiceProvider);
  return HeadlightsNotifier(prefs);
});

class HeadlightsNotifier extends StateNotifier<bool> {
  final PreferencesService _prefs;

  HeadlightsNotifier(this._prefs) : super(_autoDetectHeadlights()) {
    // Auto-update based on time
    Timer.periodic(const Duration(minutes: 1), (_) {
      if (_prefs.headlightsAuto) {
        state = _autoDetectHeadlights();
      }
    });
  }

  static bool _autoDetectHeadlights() {
    final hour = DateTime.now().hour;
    return hour < 6 || hour >= 18;
  }

  void toggle() {
    state = !state;
    _prefs.setHeadlightsOn(state);
  }

  void setAuto() {
    state = _autoDetectHeadlights();
  }
}
