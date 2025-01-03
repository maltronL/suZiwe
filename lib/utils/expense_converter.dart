import '../models/expense.dart';
import '../models/dashboard/recent_expense.dart';

class ExpenseConverter {
  static Expense fromRecentExpense(RecentExpense recentExpense) {
    return Expense(
      id: recentExpense.id,
      amount: recentExpense.amount,
      category: recentExpense.category,
      date: recentExpense.date,
    );
  }

  static RecentExpense toRecentExpense(Expense expense) {
    return RecentExpense(
      id: expense.id,
      amount: expense.amount,
      category: expense.category,
      date: expense.date,
      currency: 'ZWL', // Default currency or get from settings
    );
  }
} 