import 'package:freezed_annotation/freezed_annotation.dart';
import '../budget/transaction_model.dart';
import '../shopping/shopping_item.dart';
import 'recent_expense.dart';

part 'dashboard_state.freezed.dart';
part 'dashboard_state.g.dart';

@freezed
class DashboardState with _$DashboardState {
  const factory DashboardState({
    @Default(0.0) double totalBalance,
    @Default(0.0) double monthlyBudget,
    @Default(0.0) double monthlySpent,
    @Default([]) List<RecentExpense> recentExpenses,
    @Default([]) List<Transaction> upcomingPayments,
    @Default([]) List<ShoppingItem> shoppingList,
    @Default({}) Map<String, double> categorySpending,
    @Default({}) Map<String, double> currencyRates,
    @Default(false) bool isLoading,
    String? error,
  }) = _DashboardState;

  factory DashboardState.fromJson(Map<String, dynamic> json) => 
      _$DashboardStateFromJson(json);

  factory DashboardState.initial() => const DashboardState();
} 