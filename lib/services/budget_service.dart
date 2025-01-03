import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/budget/budget_model.dart';
import '../models/budget/transaction_model.dart' as budget_transaction;
import '../models/budget/income_model.dart';

class BudgetService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Budget Methods
  Future<Budget?> getCurrentBudget(String userId) async {
    try {
      final now = DateTime.now();
      final snapshot = await _firestore
          .collection('budgets')
          .where('userId', isEqualTo: userId)
          .where('startDate', isLessThanOrEqualTo: now)
          .where('endDate', isGreaterThanOrEqualTo: now)
          .where('isArchived', isEqualTo: false)
          .get();

      if (snapshot.docs.isEmpty) return null;
      return Budget.fromJson(snapshot.docs.first.data());
    } catch (e) {
      throw Exception('Failed to fetch current budget: $e');
    }
  }

  Future<void> createBudget(Budget budget) async {
    try {
      await _firestore
          .collection('budgets')
          .doc(budget.id)
          .set(budget.toJson());
    } catch (e) {
      throw Exception('Failed to create budget: $e');
    }
  }

  Future<void> updateBudget(Budget budget) async {
    try {
      await _firestore
          .collection('budgets')
          .doc(budget.id)
          .update(budget.toJson());
    } catch (e) {
      throw Exception('Failed to update budget: $e');
    }
  }

  // Transaction Methods
  Stream<List<budget_transaction.Transaction>> watchTransactions(
      String userId, {
        int? limit,
        DateTime? startDate,
        DateTime? endDate,
      }) {
    Query query = _firestore
        .collection('transactions')
        .where('userId', isEqualTo: userId)
        .orderBy('date', descending: true);

    if (startDate != null) {
      query = query.where('date', isGreaterThanOrEqualTo: startDate);
    }

    if (endDate != null) {
      query = query.where('date', isLessThanOrEqualTo: endDate);
    }

    if (limit != null) {
      query = query.limit(limit);
    }

    return query.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;  // Cast to correct type
        data['id'] = doc.id;
        return budget_transaction.Transaction.fromJson(data);
      }).toList();
    });
  }

  Future<budget_transaction.Transaction?> getTransactionById(String transactionId) async {
    try {
      final doc = await _firestore
          .collection('transactions')
          .doc(transactionId)
          .get();

      if (!doc.exists || doc.data() == null) return null;

      final data = doc.data()!;  // Cast to correct type
      data['id'] = doc.id;
      return budget_transaction.Transaction.fromJson(data);
    } catch (e) {
      throw Exception('Failed to get transaction: $e');
    }
  }

  Future<void> addTransaction(
    budget_transaction.Transaction transaction,
  ) async {
    try {
      await _firestore
          .collection('transactions')
          .doc(transaction.id)
          .set(transaction.toJson());
    } catch (e) {
      throw Exception('Failed to add transaction: $e');
    }
  }

  Future<void> updateTransaction(
    budget_transaction.Transaction transaction,
  ) async {
    try {
      await _firestore
          .collection('transactions')
          .doc(transaction.id)
          .update(transaction.toJson());
    } catch (e) {
      throw Exception('Failed to update transaction: $e');
    }
  }

  // Income Methods
  Future<void> addIncome(Income income) async {
    try {
      await _firestore
          .collection('incomes')
          .doc(income.id)
          .set(income.toJson());
    } catch (e) {
      throw Exception('Failed to add income: $e');
    }
  }

  Future<void> updateIncome(Income income) async {
    try {
      await _firestore
          .collection('incomes')
          .doc(income.id)
          .update(income.toJson());
    } catch (e) {
      throw Exception('Failed to update income: $e');
    }
  }

  // Analytics Methods
  Future<Map<String, double>> getMonthlySpending(
    String userId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final snapshot = await _firestore
          .collection('transactions')
          .where('userId', isEqualTo: userId)
          .where('date', isGreaterThanOrEqualTo: startDate)
          .where('date', isLessThanOrEqualTo: endDate)
          .get();

      final spending = <String, double>{};
      for (final doc in snapshot.docs) {
        final transaction = budget_transaction.Transaction.fromJson(doc.data());
        spending[transaction.category] = (spending[transaction.category] ?? 0) + 
            transaction.amount;
      }
      return spending;
    } catch (e) {
      throw Exception('Failed to fetch monthly spending: $e');
    }
  }
} 