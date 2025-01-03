import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/expense.dart';
import '../services/expense_service.dart';
import 'auth_providers.dart';

final expenseServiceProvider = Provider<ExpenseService>((ref) {
  final userId = ref.watch(currentUserProvider).value?.uid;
  return ExpenseService(userId: userId);
});

final expenseProvider = StateNotifierProvider<ExpenseNotifier, AsyncValue<List<Expense>>>((ref) {
  return ExpenseNotifier(ref);
});

class ExpenseNotifier extends StateNotifier<AsyncValue<List<Expense>>> {
  final Ref _ref;

  ExpenseNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadExpenses();
  }

  Future<void> loadExpenses() async {
    try {
      final expenses = await _ref.read(expenseServiceProvider).getExpenses();
      state = AsyncValue.data(expenses);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> deleteExpense(String id) async {
    try {
      await _ref.read(expenseServiceProvider).deleteExpense(id);
      await loadExpenses(); // Refresh the list after deletion
    } catch (e) {
      throw Exception('Failed to delete expense: $e');
    }
  }
} 