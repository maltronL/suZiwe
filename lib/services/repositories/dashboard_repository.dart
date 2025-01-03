import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rxdart/rxdart.dart';
import '../../models/dashboard/dashboard_state.dart';
import '../../models/dashboard/recent_expense.dart';
import '../../models/shopping/shopping_item.dart';
import '../currency_service.dart';


class DashboardRepository {
  final FirebaseFirestore _firestore;
  final CurrencyService _currencyService;

  DashboardRepository({
    FirebaseFirestore? firestore,
    CurrencyService? currencyService,
  }) : _firestore = firestore ?? FirebaseFirestore.instance,
        _currencyService = currencyService ?? CurrencyService();

  Future<DashboardState> getDashboardData(String userId) async {
    try {
      // Get current budget data
      final budgetSnapshot = await _firestore
          .collection('budgets')
          .where('userId', isEqualTo: userId)
          .where('isArchived', isEqualTo: false)
          .get();

      double totalBudget = 0.0;
      double spentAmount = 0.0;
      List<RecentExpense> recentExpenses = [];

      if (budgetSnapshot.docs.isNotEmpty) {
        final budgetData = budgetSnapshot.docs.first.data();
        totalBudget = (budgetData['totalBudget'] ?? 0.0).toDouble();

        // Get recent transactions
        final transactionsSnapshot = await _firestore
            .collection('transactions')
            .where('userId', isEqualTo: userId)
            .orderBy('date', descending: true)
            .limit(5)
            .get();

        recentExpenses = transactionsSnapshot.docs.map((doc) {
          final data = doc.data();
          return RecentExpense(
            id: doc.id,
            amount: (data['amount'] ?? 0.0).toDouble(),
            category: data['category'] ?? 'Other',
            date: (data['date'] as Timestamp).toDate(),
          );
        }).toList();

        // Calculate total spent
        spentAmount = recentExpenses.fold<double>(
          0.0,
              (total, expense) => total + expense.amount,
        );
      }

      // Get shopping list items
      final shoppingSnapshot = await _firestore
          .collection('shopping_lists')
          .where('userId', isEqualTo: userId)
          .where('isCompleted', isEqualTo: false)
          .get();

      final shoppingList = shoppingSnapshot.docs.map((doc) {
        final data = doc.data();
        return ShoppingItem(
          id: doc.id,
          name: data['name'] ?? '',
          estimatedPrice: (data['estimatedPrice'] ?? 0.0).toDouble(),
          priority: _parsePriority(data['priority']),
          isPurchased: data['isPurchased'] ?? false,
        );
      }).toList();

      // Get currency rates
      final currencyRates = await _currencyService.getLatestRates();

      return DashboardState(
        monthlyBudget: totalBudget,
        monthlySpent: spentAmount,
        recentExpenses: recentExpenses,
        shoppingList: shoppingList,
        currencyRates: currencyRates,
      );
    } catch (e) {
      return DashboardState(
        error: e.toString(),
      );
    }
  }

  Priority _parsePriority(String? priority) {
    switch (priority?.toLowerCase()) {
      case 'high':
        return Priority.high;
      case 'low':
        return Priority.low;
      default:
        return Priority.medium;
    }
  }

  Stream<DashboardState> watchDashboardData(String userId) {
    // Combine multiple streams into one dashboard state stream
    final budgetStream = _firestore
        .collection('budgets')
        .where('userId', isEqualTo: userId)
        .where('isArchived', isEqualTo: false)
        .snapshots();

    final transactionsStream = _firestore
        .collection('transactions')
        .where('userId', isEqualTo: userId)
        .orderBy('date', descending: true)
        .limit(5)
        .snapshots();

    final shoppingStream = _firestore
        .collection('shopping_lists')
        .where('userId', isEqualTo: userId)
        .where('isPurchased', isEqualTo: false)
        .snapshots();

    return Rx.combineLatest3(
      budgetStream,
      transactionsStream,
      shoppingStream,
          (QuerySnapshot budgetSnapshot,
          QuerySnapshot transactionsSnapshot,
          QuerySnapshot shoppingSnapshot) {
        double totalBudget = 0.0;
        double spentAmount = 0.0;

        if (budgetSnapshot.docs.isNotEmpty) {
          final budgetData = budgetSnapshot.docs.first.data() as Map<String, dynamic>;
          totalBudget = (budgetData['totalBudget'] ?? 0.0).toDouble();
        }

        final recentExpenses = transactionsSnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return RecentExpense(
            id: doc.id,
            amount: (data['amount'] ?? 0.0).toDouble(),
            category: data['category'] ?? 'Other',
            date: (data['date'] as Timestamp).toDate(),
          );
        }).toList();

        spentAmount = recentExpenses.fold<double>(
          0.0,
              (total, expense) => total + expense.amount,
        );

        final shoppingList = shoppingSnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return ShoppingItem(
            id: doc.id,
            name: data['name'] ?? '',
            estimatedPrice: (data['estimatedPrice'] ?? 0.0).toDouble(),
            priority: _parsePriority(data['priority']),
            isPurchased: data['isPurchased'] ?? false,
          );
        }).toList();

        return DashboardState(
          monthlyBudget: totalBudget,
          monthlySpent: spentAmount,
          recentExpenses: recentExpenses,
          shoppingList: shoppingList,
        );
      },
    );
  }
}