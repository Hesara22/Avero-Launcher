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

  // Dashboard layout: 'ember', 'halo', 'classic', 'horizon', 'calm'
  String get dashboardLayout => _prefs.getString('dashboard_layout') ?? 'ember';
  Future<void> setDashboardLayout(String layout) =>
      _prefs.setString('dashboard_layout', layout);

  // First run
  bool get isFirstRun => _prefs.getBool('is_first_run') ?? true;
  Future<void> setFirstRunComplete() => _prefs.setBool('is_first_run', false);

  // Headlights
  bool get headlightsOn => _prefs.getBool('headlights_on') ?? false;
  Future<void> setHeadlightsOn(bool on) => _prefs.setBool('headlights_on', on);

  bool get headlightsAuto => _prefs.getBool('headlights_auto') ?? true;
  Future<void> setHeadlightsAuto(bool auto) =>
      _prefs.setBool('headlights_auto', auto);
}
