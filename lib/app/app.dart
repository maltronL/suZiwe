import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_providers.dart';
import '../providers/preferences_provider.dart';
import 'theme.dart';
import 'routes.dart';

class SuZiweApp extends ConsumerWidget {
  const SuZiweApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.read(authServiceProvider).initialize();

    // Watch auth and preferences state
    ref.listen(currentUserProvider, (previous, next) {
      next.whenData((user) {
        if (user == null) {
          router.go('/login');
        } else {
          final hasCompletedOnboarding =
              ref.read(preferencesProvider).hasCompletedOnboarding;
          if (!hasCompletedOnboarding) {
            router.go('/onboarding');
          } else {
            router.go('/home');
          }
        }
      });
    });

    return MaterialApp.router(
      title: 'suZiwe',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: router,
    );
  }
}