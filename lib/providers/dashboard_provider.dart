import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/dashboard/dashboard_state.dart';
import '../repositories/dashboard_repository.dart';

final dashboardProvider = StateNotifierProvider<DashboardNotifier, AsyncValue<DashboardState>>((ref) {
  final repository = ref.watch(dashboardRepositoryProvider);
  return DashboardNotifier(repository);
});

class DashboardNotifier extends StateNotifier<AsyncValue<DashboardState>> {
  final DashboardRepository _repository;
  DashboardNotifier(this._repository) : super(const AsyncValue.loading()){
    loadDashboardData();
  }

  Future<void> loadDashboardData() async {
    try {
      state = const AsyncValue.loading();
      // Load your dashboard data
      final dashboard = await _repository.getDashboardData();
      state = AsyncValue.data(dashboard);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
  void watchDashboardUpdates() {
    _repository.watchDashboardData().listen(
            (dashboard) {
          state = AsyncValue.data(dashboard);
        },
        onError: (error, stack) {
          state = AsyncValue.error(error, stack);
        }
    );
  }
  Future<void> refreshData() async {
    await loadDashboardData();
  }

}