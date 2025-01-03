import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/expense.dart';
import '../core/result.dart';

class ExpenseService {
  final String? userId;
  final FirebaseFirestore _firestore;

  ExpenseService({
    this.userId,
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _expensesCollection =>
      _firestore.collection('users').doc(userId).collection('expenses');

  Future<List<Expense>> getExpenses() async {
    if (userId == null) return [];

    try {
      final snapshot = await _expensesCollection
          .orderBy('date', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => Expense.fromJson({...doc.data(), 'id': doc.id}))
          .toList();
    } catch (e) {
      throw Exception('Failed to get expenses: $e');
    }
  }

  Future<Result<void>> addExpense(Expense expense) async {
    if (userId == null) {
      return const Result.failure('User not authenticated');
    }

    try {
      await _expensesCollection.doc(expense.id).set(expense.toJson());
      return const Result.success(null);
    } catch (e) {
      return Result.failure('Failed to add expense: $e');
    }
  }

  Future<Result<void>> updateExpense(Expense expense) async {
    if (userId == null) {
      return const Result.failure('User not authenticated');
    }

    try {
      await _expensesCollection.doc(expense.id).update(expense.toJson());
      return const Result.success(null);
    } catch (e) {
      return Result.failure('Failed to update expense: $e');
    }
  }

  Future<Result<void>> deleteExpense(String id) async {
    if (userId == null) {
      return const Result.failure('User not authenticated');
    }

    try {
      await _expensesCollection.doc(id).delete();
      return const Result.success(null);
    } catch (e) {
      return Result.failure('Failed to delete expense: $e');
    }
  }
} 