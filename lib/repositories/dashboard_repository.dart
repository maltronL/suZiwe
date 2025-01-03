import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/dashboard/dashboard_state.dart';
import '../models/shopping/shopping_item.dart';
import '../models/dashboard/recent_expense.dart';
import 'package:rxdart/rxdart.dart';
import '../providers/app_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class DashboardRepository {
  final FirebaseFirestore _firestore;
  final String _userId;
  final Ref _ref;

  DashboardRepository(this._ref) : 
    _firestore = FirebaseFirestore.instance,
    _userId = _ref.read(authServiceProvider).currentUser!.uid;

  // Get all dashboard data in one call
  Future<DashboardState> getDashboardData() async {
    try {
      final expensesFuture = getRecentExpenses();
      final shoppingListFuture = getShoppingList();
      final currencyRatesFuture = getCurrencyRates();

      // Execute all futures in parallel
      final results = await Future.wait([
        expensesFuture,
        shoppingListFuture,
        currencyRatesFuture,
      ]);

      return DashboardState(
        recentExpenses: results[0] as List<RecentExpense>,
        shoppingList: results[1] as List<ShoppingItem>,
        currencyRates: results[2] as Map<String, double>,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      throw Exception('Failed to load dashboard data: $e');
    }
  }

  // Existing methods
  Future<List<RecentExpense>> getRecentExpenses() async {
    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(_userId)
          .collection('expenses')
          .orderBy('date', descending: true)
          .limit(5)
          .get();

      return snapshot.docs
          .map((doc) => RecentExpense.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    } catch (e) {
      throw Exception('Failed to load recent expenses: $e');
    }
  }

  Future<List<ShoppingItem>> getShoppingList() async {
    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(_userId)
          .collection('shopping_items')
          .get();

      return snapshot.docs
          .map((doc) => ShoppingItem.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    } catch (e) {
      throw Exception('Failed to load shopping list: $e');
    }
  }

  Future<Map<String, double>> getCurrencyRates() async {
    try {
      final snapshot = await _firestore
          .collection('currency_rates')
          .doc('latest')
          .get();

      if (!snapshot.exists) {
        return {'USD': 1.0}; // Default fallback
      }

      return Map<String, double>.from(snapshot.data()?['rates'] ?? {'USD': 1.0});
    } catch (e) {
      throw Exception('Failed to load currency rates: $e');
    }
  }

  // Add methods for real-time updates
  Stream<DashboardState> watchDashboardData() {
    final expensesStream = _firestore
        .collection('users')
        .doc(_userId)
        .collection('expenses')
        .orderBy('date', descending: true)
        .limit(5)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => RecentExpense.fromJson({...doc.data(), 'id': doc.id}))
            .toList());

    final shoppingListStream = _firestore
        .collection('users')
        .doc(_userId)
        .collection('shopping_items')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ShoppingItem.fromJson({...doc.data(), 'id': doc.id}))
            .toList());

    final currencyRatesStream = _firestore
        .collection('currency_rates')
        .doc('latest')
        .snapshots()
        .map((snapshot) => Map<String, double>.from(snapshot.data()?['rates'] ?? {'USD': 1.0}));

    // Using Rx.combineLatest3 instead of Stream.combineLatest3
    return Rx.combineLatest3(
      expensesStream,
      shoppingListStream,
      currencyRatesStream,
      (List<RecentExpense> expenses, 
       List<ShoppingItem> shoppingList,
       Map<String, double> rates) {
        return DashboardState(
          recentExpenses: expenses,
          shoppingList: shoppingList,
          currencyRates: rates,
          isLoading: false,
          error: null,
        );
      },
    );
  }
}

// Repository provider
final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository(ref);
});