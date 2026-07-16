import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsState {
  final ThemeMode themeMode;
  final Locale locale;

  SettingsState({
    required this.themeMode,
    required this.locale,
  });

  SettingsState copyWith({
    ThemeMode? themeMode,
    Locale? locale,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
    );
  }
}

class SettingsNotifier extends StateNotifier<SettingsState> {
  static const _themeKey = 'dark_mode';
  static const _langKey = 'lang';

  final SharedPreferences _prefs;

  SettingsNotifier(this._prefs)
      : super(
          SettingsState(
            themeMode: (_prefs.getBool(_themeKey) ?? false) ? ThemeMode.dark : ThemeMode.light,
            locale: Locale(_prefs.getString(_langKey) ?? 'en'),
          ),
        );

  bool get isDarkMode => state.themeMode == ThemeMode.dark;

  void toggleTheme(bool isDark) {
    _prefs.setBool(_themeKey, isDark);
    state = state.copyWith(themeMode: isDark ? ThemeMode.dark : ThemeMode.light);
  }

  void setLanguage(String langCode) {
    _prefs.setString(_langKey, langCode);
    state = state.copyWith(locale: Locale(langCode));
  }
}

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences not initialized');
});

final settingsProvider = StateNotifierProvider<SettingsNotifier, SettingsState>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return SettingsNotifier(prefs);
});
