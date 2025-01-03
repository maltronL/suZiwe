import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/mockito.dart';
import 'package:suziwe/providers/budget_providers.dart';
import 'package:suziwe/providers/auth_providers.dart';
import 'package:suziwe/services/budget_service.dart';
import 'package:suziwe/models/budget/budget_model.dart';
import 'package:suziwe/models/budget/transaction_model.dart' as budget_transaction;
import 'package:suziwe/models/budget/income_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MockBudgetService extends Mock implements BudgetService {}
class MockUser extends Mock implements User {}

void main() {
  late ProviderContainer container;
  late MockBudgetService mockService;
  late MockUser mockUser;
  late Budget testBudget;
  final now = DateTime.now();

  setUp(() {
    mockService = MockBudgetService();
    mockUser = MockUser();
    when(mockUser.uid).thenReturn('test-user-id');

    testBudget = Budget(
      id: 'test-budget',
      userId: 'test-user-id',
      name: 'Test Budget',
      currency: 'ZWL',
      monthlyLimit: 1000.0,
      categoryLimits: {
        'Food': 500.0,
        'Transport': 300.0,
      },
      startDate: now,
      endDate: now.add(const Duration(days: 30)),
      transactions: [
        budget_transaction.Transaction(
          id: 'trans-1',
          userId: 'test-user-id',
          amount: 200.0,
          category: 'Food',
          date: now,
          budgetId: 'test-budget',
        ),
      ],
      incomes: [
        Income(
          id: 'income-1',
          userId: 'test-user-id',
          amount: 1500.0,
          source: 'Salary',
          date: now,
          budgetId: 'test-budget',
        ),
      ],
    );

    container = ProviderContainer(
      overrides: [
        budgetServiceProvider.overrideWithValue(mockService),
        currentUserProvider.overrideWith(
          (ref) => Stream.value(mockUser),
        ),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('BudgetProviders', () {
    test('should load current budget', () async {
      when(mockService.getCurrentBudget('test-user-id'))
          .thenAnswer((_) async => testBudget);

      final budget = await container.read(currentBudgetProvider.future);
      
      expect(budget?.id, 'test-budget');
      expect(budget?.monthlyLimit, 1000.0);
      expect(budget?.categoryLimits['Food'], 500.0);
    });

    test('should watch transactions', () async {
      final testTransactions = [
        budget_transaction.Transaction(
          id: 'trans-1',
          userId: 'test-user-id',
          amount: 200.0,
          category: 'Food',
          date: now,
          budgetId: 'test-budget',
        ),
      ];

      when(mockService.watchTransactions('test-user-id'))
          .thenAnswer((_) => Stream.value(testTransactions));

      final transactions = await container.read(transactionsProvider.future);
      
      expect(transactions.length, 1);
      expect(transactions.first.category, 'Food');
    });

    test('should get monthly spending', () async {
      final testSpending = {
        'Food': 200.0,
        'Transport': 150.0,
      };

      final startDate = DateTime(now.year, now.month, 1);
      final endDate = DateTime(now.year, now.month + 1, 0);

      when(mockService.getMonthlySpending(
        'test-user-id',
        startDate,
        endDate,
      )).thenAnswer((_) async => testSpending);

      final spending = await container.read(monthlySpendingProvider.future);
      
      expect(spending['Food'], 200.0);
      expect(spending['Transport'], 150.0);
    });

    test('should manage budget state', () async {
      when(mockService.getCurrentBudget('test-user-id'))
          .thenAnswer((_) async => testBudget);

      final notifier = container.read(budgetStateProvider.notifier);
      await notifier.loadCurrentBudget();

      final budgetState = container.read(budgetStateProvider);
      expect(budgetState.value?.id, 'test-budget');
    });

    test('should calculate budget metrics', () async {
      when(mockService.getCurrentBudget('test-user-id'))
          .thenAnswer((_) async => testBudget);

      await container.read(currentBudgetProvider.future);

      final balance = container.read(budgetBalanceProvider);
      final progress = container.read(budgetProgressProvider);
      final categoryAlerts = container.read(categoryAlertsProvider);

      expect(balance, 1300.0); // 1500 income - 200 expenses
      expect(progress, 0.2); // 200 expenses / 1000 monthly limit
      expect(categoryAlerts, isEmpty); // No categories over budget
    });
  });
} 