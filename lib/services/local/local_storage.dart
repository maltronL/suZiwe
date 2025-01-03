import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  final SharedPreferences _prefs;

  LocalStorage(this._prefs);

  static Future<LocalStorage> getInstance() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalStorage(prefs);
  }

  Future<void> saveString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  String? getString(String key) {
    return _prefs.getString(key);
  }

  Future<void> saveBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  bool? getBool(String key) {
    return _prefs.getBool(key);
  }

  Future<void> saveInt(String key, int value) async {
    await _prefs.setInt(key, value);
  }

  int? getInt(String key) {
    return _prefs.getInt(key);
  }

  Future<void> saveDouble(String key, double value) async {
    await _prefs.setDouble(key, value);
  }

  double? getDouble(String key) {
    return _prefs.getDouble(key);
  }

  Future<void> saveStringList(String key, List<String> value) async {
    await _prefs.setStringList(key, value);
  }

  List<String>? getStringList(String key) {
    return _prefs.getStringList(key);
  }

  bool hasKey(String key) {
    return _prefs.containsKey(key);
  }

  Future<void> remove(String key) async {
    await _prefs.remove(key);
  }

  Future<void> clear() async {
    await _prefs.clear();
  }

  // Convenience methods for common operations
  Future<void> setOnboardingCompleted(bool completed) async {
    await saveBool('onboarding_completed', completed);
  }

  bool isOnboardingCompleted() {
    return getBool('onboarding_completed') ?? false;
  }

  Future<void> setDarkMode(bool enabled) async {
    await saveBool('dark_mode', enabled);
  }

  bool isDarkMode() {
    return getBool('dark_mode') ?? false;
  }

  Future<void> setLocale(String locale) async {
    await saveString('locale', locale);
  }

  String getLocale() {
    return getString('locale') ?? 'en';
  }

  Future<void> setCurrency(String currency) async {
    await saveString('preferred_currency', currency);
  }

  String getCurrency() {
    return getString('preferred_currency') ?? 'ZWL';
  }
}