import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String _onboardingKey = 'onboarding_completed';
  static const String _themeKey = 'dark_mode';
  static const String _localeKey = 'locale';

  late SharedPreferences _prefs;

  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> setOnboardingCompleted(bool completed) async {
    await _prefs.setBool(_onboardingKey, completed);
  }

  bool isOnboardingCompleted() {
    return _prefs.getBool(_onboardingKey) ?? false;
  }

  Future<void> setDarkMode(bool enabled) async {
    await _prefs.setBool(_themeKey, enabled);
  }

  bool isDarkMode() {
    return _prefs.getBool(_themeKey) ?? false;
  }

  Future<void> setLocale(String locale) async {
    await _prefs.setString(_localeKey, locale);
  }

  String getLocale() {
    return _prefs.getString(_localeKey) ?? 'en';
  }
} 