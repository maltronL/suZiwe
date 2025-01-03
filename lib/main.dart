import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suziwe/providers/preferences_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';

import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  final sharedPrefs = await initializeSharedPreferences();

  runApp(
    ProviderScope(
      overrides: [sharedPrefs],
      child: const SuZiweApp(),
    ),
  );
}



Future<Override> initializeSharedPreferences() async {
  final prefs = await SharedPreferences.getInstance();
  return sharedPreferencesProvider.overrideWithValue(prefs);
}