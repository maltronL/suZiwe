import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/mockito.dart';
import 'package:suziwe/core/result.dart';
import 'package:suziwe/providers/expense_providers.dart';
import 'package:suziwe/services/expense_service.dart';
import 'package:suziwe/models/expense.dart';

class MockExpenseService extends Mock implements ExpenseService {}

void main() {
  late ProviderContainer container;
  late MockExpenseService mockService;
  late Expense testExpense;

  setUp(() {
    mockService = MockExpenseService();
    testExpense = Expense(
      id: 'test-id',
      amount: 100.0,
      category: 'Food',
      date: DateTime.now(),
    );

    container = ProviderContainer(
      overrides: [
        expenseServiceProvider.overrideWithValue(mockService),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('ExpenseProviders', () {
    test('should load expenses', () async {
      when(mockService.getExpenses())
          .thenAnswer((_) async => [testExpense]);

      final notifier = container.read(expenseProvider.notifier);
      await notifier.loadExpenses();

      final state = container.read(expenseProvider);
      
      expect(state.value?.length, 1);
      expect(state.value?.first.id, 'test-id');
    });

    test('should handle loading error', () async {
      when(mockService.getExpenses())
          .thenThrow(Exception('Failed to load'));

      final notifier = container.read(expenseProvider.notifier);
      await notifier.loadExpenses();

      final state = container.read(expenseProvider);
      
      expect(state.hasError, true);
      expect(state.error.toString(), contains('Failed to load'));
    });

    test('should delete expense', () async {
      const testId = 'test-id';
      
      when(mockService.deleteExpense(testId))
          .thenAnswer((_) async => const Result<void>.success(null));
      when(mockService.getExpenses())
          .thenAnswer((_) async => []);

      final notifier = container.read(expenseProvider.notifier);
      await notifier.deleteExpense(testId);

      verify(mockService.deleteExpense(testId)).called(1);
      verify(mockService.getExpenses()).called(1);
    });
  });
} 