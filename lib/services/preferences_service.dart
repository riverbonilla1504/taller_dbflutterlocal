import 'package:hive/hive.dart';
import 'package:game_getx_flutter/model/user_preferences.dart';
import 'package:game_getx_flutter/model/game_icon.dart';

class PreferencesService {
  static const String _boxName = 'userPreferences';
  static const String _preferencesKey = 'preferences';
  Box? _preferencesBox;

  Future<void> init() async {
    _preferencesBox = await Hive.openBox(_boxName);
  }

  UserPreferences getPreferences() {
    final Map<String, dynamic>? data = _preferencesBox?.get(_preferencesKey);
    if (data != null) {
      return UserPreferences.fromMap(data);
    }
    return UserPreferences(); // Valores por defecto
  }

  Future<void> savePreferences(UserPreferences preferences) async {
    await _preferencesBox?.put(_preferencesKey, preferences.toMap());
  }

  Future<void> updateScore(int score) async {
    final UserPreferences preferences = getPreferences();
    preferences.score = score;
    await savePreferences(preferences);
  }

  Future<void> updateColorScheme(int colorSchemeIndex) async {
    final UserPreferences preferences = getPreferences();
    preferences.colorSchemeIndex = colorSchemeIndex;
    await savePreferences(preferences);
  }

  Future<void> updateIcon(int iconIndex) async {
    final UserPreferences preferences = getPreferences();
    preferences.selectedIcon = GameIcon.values[iconIndex];
    await savePreferences(preferences);
  }
}
