import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  final SharedPreferences _prefs;

  PreferencesService(this._prefs);

  // Selected car
  String? get selectedCarModelId => _prefs.getString('selected_car_model_id');
  Future<void> setSelectedCarModelId(String id) =>
      _prefs.setString('selected_car_model_id', id);

  // Selected color
  String? get selectedColorId => _prefs.getString('selected_color_id');
  Future<void> setSelectedColorId(String id) =>
      _prefs.setString('selected_color_id', id);

  // Theme mode: 'dark', 'light', 'auto'
  String get themeMode => _prefs.getString('theme_mode') ?? 'dark';
  Future<void> setThemeMode(String mode) =>
      _prefs.setString('theme_mode', mode);

  // First run
  bool get isFirstRun => _prefs.getBool('is_first_run') ?? true;
  Future<void> setFirstRunComplete() => _prefs.setBool('is_first_run', false);

  // Headlights on
  bool get headlightsOn => _prefs.getBool('headlights_on') ?? false;
  Future<void> setHeadlightsOn(bool on) => _prefs.setBool('headlights_on', on);
}
