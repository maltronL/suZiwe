import 'package:flutter_test/flutter_test.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:suziwe/services/budget_service.dart';
import 'package:suziwe/models/budget/budget_model.dart';
import 'package:suziwe/models/budget/transaction_model.dart';

void main() {
  late FakeFirebaseFirestore fakeFirestore;
  late BudgetService budgetService;
  late Budget testBudget;
  late Transaction testTransaction;
  final now = DateTime.now();

  setUp(() {
    fakeFirestore = FakeFirebaseFirestore();
    budgetService = BudgetService();
    
    testBudget = Budget(
      id: 'test-budget',
      userId: 'test-user',
      name: 'Monthly Budget',
      currency: 'ZWL',
      monthlyLimit: 1000.0,
      categoryLimits: {
        'Food': 500.0,
        'Transport': 300.0,
      },
      startDate: now,
      endDate: now.add(const Duration(days: 30)),
    );

    testTransaction = Transaction(
      id: 'test-transaction',
      userId: 'test-user',
      amount: 100.0,
      category: 'Food',
      date: now,
      currency: 'ZWL',
      budgetId: testBudget.id,
    );
  });

  group('BudgetService', () {
    test('should create and get current budget', () async {
      await budgetService.createBudget(testBudget);

      final budget = await budgetService.getCurrentBudget('test-user');

      expect(budget, isNotNull);
      expect(budget?.name, 'Monthly Budget');
      expect(budget?.monthlyLimit, 1000.0);
      expect(budget?.categoryLimits['Food'], 500.0);
    });

    test('should add transaction', () async {
      await budgetService.createBudget(testBudget);
      await budgetService.addTransaction(testTransaction);

      final transactions = budgetService.watchTransactions('test-user');
      
      await expectLater(
        transactions,
        emits(isA<List<Transaction>>()
          .having((list) => list.length, 'length', 1)
          .having((list) => list.first.amount, 'amount', 100.0)
          .having((list) => list.first.category, 'category', 'Food')),
      );
    });

    test('should get transaction by id', () async {
      await budgetService.addTransaction(testTransaction);

      final transaction = await budgetService.getTransactionById(testTransaction.id);

      expect(transaction, isNotNull);
      expect(transaction?.amount, 100.0);
      expect(transaction?.category, 'Food');
    });

    test('should get monthly spending', () async {
      await budgetService.addTransaction(testTransaction);

      final spending = await budgetService.getMonthlySpending(
        'test-user',
        now.subtract(const Duration(days: 1)),
        now.add(const Duration(days: 1)),
      );

      expect(spending['Food'], 100.0);
    });

    test('should update transaction', () async {
      await budgetService.addTransaction(testTransaction);

      final updatedTransaction = testTransaction.copyWith(
        amount: 150.0,
      );

      await budgetService.updateTransaction(updatedTransaction);

      final transaction = await budgetService.getTransactionById(testTransaction.id);
      expect(transaction?.amount, 150.0);
    });

    test('should update budget', () async {
      await budgetService.createBudget(testBudget);

      final updatedBudget = testBudget.copyWith(
        monthlyLimit: 1500.0,
      );

      await budgetService.updateBudget(updatedBudget);

      final budget = await budgetService.getCurrentBudget('test-user');
      expect(budget?.monthlyLimit, 1500.0);
    });
  });
} 