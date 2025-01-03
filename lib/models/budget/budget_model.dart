import 'package:freezed_annotation/freezed_annotation.dart';
import 'transaction_model.dart';
import 'income_model.dart';

part 'budget_model.freezed.dart';
part 'budget_model.g.dart';

@freezed
class Budget with _$Budget {
  const Budget._(); // Private constructor for adding methods

  const factory Budget({
    required String id,
    required String userId,
    required String name,
    required String currency,
    required double monthlyLimit,
    required Map<String, double> categoryLimits,
    required DateTime startDate,
    required DateTime endDate,
    @Default([]) List<Transaction> transactions,
    @Default([]) List<Income> incomes,
    @Default(false) bool isArchived,
  }) = _Budget;

  factory Budget.fromJson(Map<String, dynamic> json) => _$BudgetFromJson(json);

  // Computed properties
  double get totalExpenses => transactions.fold(
    0, 
    (sum, transaction) => sum + transaction.amount,
  );

  double get totalIncome => incomes.fold(
    0, 
    (sum, income) => sum + income.amount,
  );

  double get balance => totalIncome - totalExpenses;

  double get totalBudget => monthlyLimit;

  Map<String, double> get categorySpending {
    final spending = <String, double>{};
    for (final transaction in transactions) {
      spending[transaction.category] = 
          (spending[transaction.category] ?? 0) + transaction.amount;
    }
    return spending;
  }

  bool isCategoryOverBudget(String category) {
    final limit = categoryLimits[category] ?? double.infinity;
    final spent = categorySpending[category] ?? 0;
    return spent > limit;
  }
} 