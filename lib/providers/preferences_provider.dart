import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});

final preferencesProvider = StateNotifierProvider<PreferencesNotifier, PreferencesState>((ref) {
  final sharedPrefs = ref.watch(sharedPreferencesProvider);
  return PreferencesNotifier(sharedPrefs);
});

class PreferencesState {
  final bool hasCompletedOnboarding;
  final String preferredCurrency;
  final String language;

  PreferencesState({
    this.hasCompletedOnboarding = false,
    this.preferredCurrency = 'USD',
    this.language = 'en',
  });

  PreferencesState copyWith({
    bool? hasCompletedOnboarding,
    String? preferredCurrency,
    String? language,
  }) {
    return PreferencesState(
      hasCompletedOnboarding: hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      preferredCurrency: preferredCurrency ?? this.preferredCurrency,
      language: language ?? this.language,
    );
  }
}

class PreferencesNotifier extends StateNotifier<PreferencesState> {
  final SharedPreferences _prefs;

  PreferencesNotifier(this._prefs) : super(PreferencesState()) {
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    state = PreferencesState(
      hasCompletedOnboarding: _prefs.getBool('hasCompletedOnboarding') ?? false,
      preferredCurrency: _prefs.getString('preferredCurrency') ?? 'USD',
      language: _prefs.getString('language') ?? 'en',
    );
  }

  Future<void> setHasCompletedOnboarding(bool value) async {
    await _prefs.setBool('hasCompletedOnboarding', value);
    state = state.copyWith(hasCompletedOnboarding: value);
  }

  Future<void> setPreferredCurrency(String currency) async {
    await _prefs.setString('preferredCurrency', currency);
    state = state.copyWith(preferredCurrency: currency);
  }

  Future<void> setLanguage(String language) async {
    await _prefs.setString('language', language);
    state = state.copyWith(language: language);
  }
} 