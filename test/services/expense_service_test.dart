import 'package:flutter_test/flutter_test.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:suziwe/services/expense_service.dart';
import 'package:suziwe/models/expense.dart';
import '../helpers/test_helpers.dart';

void main() {
  late FakeFirebaseFirestore fakeFirestore;
  late ExpenseService expenseService;
  late Expense testExpense;

  setUp(() {
    fakeFirestore = FakeFirebaseFirestore();
    expenseService = ExpenseService(
      userId: 'test-user',
      firestore: fakeFirestore,
    );
    testExpense = Expense(
      id: 'test-id',
      amount: 100.0,
      category: 'Food',
      date: TestData.testDate,
    );
  });

  group('ExpenseService', () {
    test('should add expense', () async {
      final result = await expenseService.addExpense(testExpense);

      expect(result.isSuccess, true);

      final doc = await fakeFirestore
          .collection('users')
          .doc('test-user')
          .collection('expenses')
          .doc(testExpense.id)
          .get();

      expect(doc.exists, true);
      expect(doc.data()?['amount'], 100.0);
    });

    test('should get expenses', () async {
      // Add test expenses
      await expenseService.addExpense(testExpense);
      await expenseService.addExpense(
        Expense(
          id: 'test-id-2',
          amount: 200.0,
          category: 'Transport',
          date: TestData.testDate,
        ),
      );

      final expenses = await expenseService.getExpenses();

      expect(expenses.length, 2);
      expect(expenses.first.amount, 100.0);
      expect(expenses.last.amount, 200.0);
    });

    test('should update expense', () async {
      await expenseService.addExpense(testExpense);

      final updatedExpense = Expense(
        id: testExpense.id,
        amount: 150.0,
        category: 'Food',
        date: TestData.testDate,
      );

      final result = await expenseService.updateExpense(updatedExpense);

      expect(result.isSuccess, true);

      final doc = await fakeFirestore
          .collection('users')
          .doc('test-user')
          .collection('expenses')
          .doc(testExpense.id)
          .get();

      expect(doc.data()?['amount'], 150.0);
    });

    test('should delete expense', () async {
      await expenseService.addExpense(testExpense);
      
      final result = await expenseService.deleteExpense(testExpense.id);

      expect(result.isSuccess, true);

      final doc = await fakeFirestore
          .collection('users')
          .doc('test-user')
          .collection('expenses')
          .doc(testExpense.id)
          .get();

      expect(doc.exists, false);
    });

    test('should handle errors when user is not authenticated', () async {
      final unauthenticatedService = ExpenseService(userId: null);
      
      final result = await unauthenticatedService.addExpense(testExpense);

      expect(result.isSuccess, false);
      expect(result.error, 'User not authenticated');
    });
  });
} 