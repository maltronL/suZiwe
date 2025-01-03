import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/budget/budget_model.dart';
import '../models/budget/income_model.dart';
import '../models/budget/transaction_model.dart' as budget_transaction;
import '../services/budget_service.dart';
import 'auth_providers.dart';

// Budget service provider
final budgetServiceProvider = Provider<BudgetService>((ref) {
  return BudgetService();
});

// Current budget provider
final currentBudgetProvider = FutureProvider<Budget?>((ref) async {
  final userId = ref.watch(currentUserProvider).value?.uid;
  if (userId == null) return null;
  return ref.read(budgetServiceProvider).getCurrentBudget(userId);
});

// Monthly spending provider
final monthlySpendingProvider = FutureProvider<Map<String, double>>((ref) async {
  final userId = ref.watch(currentUserProvider).value?.uid;
  if (userId == null) return {};

  final now = DateTime.now();
  final startDate = DateTime(now.year, now.month, 1);
  final endDate = DateTime(now.year, now.month + 1, 0);

  return ref.read(budgetServiceProvider).getMonthlySpending(
    userId,
    startDate,
    endDate,
  );
});

// Transactions provider
final transactionsProvider = StreamProvider<List<budget_transaction.Transaction>>((ref) {
  final userId = ref.watch(currentUserProvider).value?.uid;
  if (userId == null) return Stream.value([]);
  
  return ref.read(budgetServiceProvider).watchTransactions(userId);
});

// Recent transactions provider
final recentTransactionsProvider = StreamProvider<List<budget_transaction.Transaction>>((ref) {
  final userId = ref.watch(currentUserProvider).value?.uid;
  if (userId == null) return Stream.value([]);
  
  return ref.read(budgetServiceProvider).watchTransactions(
    userId,
    limit: 5,
  );
});

// Transaction by ID provider
final transactionByIdProvider = FutureProvider.family<budget_transaction.Transaction?, String>((ref, transactionId) async {
  final userId = ref.watch(currentUserProvider).value?.uid;
  if (userId == null) return null;
  
  return ref.read(budgetServiceProvider).getTransactionById(transactionId);
});

// Budget state notifier
final budgetStateProvider = StateNotifierProvider<BudgetStateNotifier, 
    AsyncValue<Budget?>>((ref) {
  return BudgetStateNotifier(ref);
});

class BudgetStateNotifier extends StateNotifier<AsyncValue<Budget?>> {
  final Ref _ref;

  BudgetStateNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadCurrentBudget();
  }

  Future<void> loadCurrentBudget() async {
    try {
      final userId = _ref.read(currentUserProvider).value?.uid;
      if (userId == null) {
        state = const AsyncValue.data(null);
        return;
      }

      final budget = await _ref.read(budgetServiceProvider).getCurrentBudget(userId);
      state = AsyncValue.data(budget);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> createBudget(Budget budget) async {
    try {
      await _ref.read(budgetServiceProvider).createBudget(budget);
      await loadCurrentBudget();
    } catch (e) {
      throw Exception('Failed to create budget: $e');
    }
  }

  Future<void> addTransaction(budget_transaction.Transaction transaction) async {
    try {
      final budget = state.value;
      if (budget == null) throw Exception('No active budget');

      final updatedTransaction = transaction.copyWith(budgetId: budget.id);
      
      await _ref.read(budgetServiceProvider).addTransaction(updatedTransaction);
      await loadCurrentBudget();
    } catch (e) {
      throw Exception('Failed to add transaction: $e');
    }
  }

  Future<void> addIncome(Income income) async {
    try {
      final budget = state.value;
      if (budget == null) throw Exception('No active budget');

      final updatedIncome = income.copyWith(budgetId: budget.id);
      
      await _ref.read(budgetServiceProvider).addIncome(updatedIncome);
      await loadCurrentBudget();
    } catch (e) {
      throw Exception('Failed to add income: $e');
    }
  }
}

// Category spending provider
final categorySpendingProvider = Provider<Map<String, double>>((ref) {
  final budget = ref.watch(currentBudgetProvider).value;
  if (budget == null) return {};
  return budget.categorySpending;
});

// Category limits provider
final categoryLimitsProvider = Provider<Map<String, double>>((ref) {
  final budget = ref.watch(currentBudgetProvider).value;
  if (budget == null) return {};
  return budget.categoryLimits;
});

// Budget balance provider
final budgetBalanceProvider = Provider<double>((ref) {
  final budget = ref.watch(currentBudgetProvider).value;
  if (budget == null) return 0.0;
  return budget.balance;
});

// Budget progress provider
final budgetProgressProvider = Provider<double>((ref) {
  final budget = ref.watch(currentBudgetProvider).value;
  if (budget == null) return 0.0;
  return budget.totalExpenses / budget.totalBudget;
});

// Category alerts provider
final categoryAlertsProvider = Provider<List<String>>((ref) {
  final budget = ref.watch(currentBudgetProvider).value;
  if (budget == null) return [];
  
  return budget.categoryLimits.keys
      .where((category) => budget.isCategoryOverBudget(category))
      .toList();
}); 