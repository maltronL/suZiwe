import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/auth_service.dart';
import '../services/budget_service.dart';
import '../services/currency_service.dart';

// Service Providers
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

final budgetServiceProvider = Provider<BudgetService>((ref) {
  return BudgetService();
});

final currencyServiceProvider = Provider<CurrencyService>((ref) {
  return CurrencyService();
});

// App Initialization Provider
final appInitializationProvider = FutureProvider<void>((ref) async {
  final authService = ref.read(authServiceProvider);
  await authService.initialize();
}); 