import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/services/speed_service.dart';
import '../../../core/services/music_service.dart';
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
