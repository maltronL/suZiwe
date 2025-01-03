import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/dashboard_repository.dart';
import '../services/budget_service.dart';
import '../services/currency_service.dart';


// Service providers (if not defined elsewhere)
final budgetServiceProvider = Provider<BudgetService>((ref) {
  return BudgetService();
});

final currencyServiceProvider = Provider<CurrencyService>((ref) {
  return CurrencyService();
});

// Repository providers
final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository(ref);  // Pass ref as required by your DashboardRepository constructor
});

// If you need to combine multiple repositories
final repositoryProvider = Provider<RepositoryProvider>((ref) {
  return RepositoryProvider(
    dashboardRepository: ref.watch(dashboardRepositoryProvider),
  );
});

// Optional: If you have a RepositoryProvider class
class RepositoryProvider {
  final DashboardRepository dashboardRepository;

  RepositoryProvider({
    required this.dashboardRepository,
  });
} 