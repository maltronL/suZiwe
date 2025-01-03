import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/mockito.dart';
import 'package:suziwe/providers/expense_providers.dart';
import 'package:suziwe/screens/expense/edit_expense_screen.dart';
import 'package:suziwe/services/expense_service.dart';
import 'package:suziwe/models/expense.dart';

import '../helpers/firebase_mocks.dart';

class MockExpenseService extends Mock implements ExpenseService {}

void main() {
  setUpAll(() async {
    setupFirebaseAuthMocks();
    await Firebase.initializeApp();
  });
  group('EditExpenseScreen', () {
    late MockExpenseService mockExpenseService;
    late Expense testExpense;

    setUp(() {
      mockExpenseService = MockExpenseService();
      testExpense = Expense(
        id: 'test-id',
        amount: 100.0,
        category: 'Food',
        date: DateTime.now(),
      );
    });

    testWidgets('should load and display expense details',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            expenseServiceProvider.overrideWithValue(mockExpenseService),
          ],
          child: MaterialApp(
            home: EditExpenseScreen(expense: testExpense),
          ),
        ),
      );

      // Verify expense details are pre-filled
      expect(find.text('100.0'), findsOneWidget);
      expect(find.text('Food'), findsOneWidget);
    });

    testWidgets('should update expense', (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            expenseServiceProvider.overrideWithValue(mockExpenseService),
          ],
          child: MaterialApp(
            home: EditExpenseScreen(expense: testExpense),
          ),
        ),
      );

      // Modify amount
      await tester.enterText(
          find.byType(TextFormField).first,
          '200'
      );

      // Submit form
      await tester.tap(find.text('Update Expense'));
      await tester.pumpAndSettle();

      // Verify update was called with concrete Expense object
      verify(mockExpenseService.updateExpense(Expense(
        id: 'test-id',
        amount: 200.0,
        category: 'Food',
        date: testExpense.date,
      ))).called(1);
    });

    testWidgets('should show discard changes dialog',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: EditExpenseScreen(expense: testExpense),
          ),
        ),
      );

      // Make changes
      await tester.enterText(
        find.byType(TextFormField).first, 
        '200'
      );

      // Try to close screen
      await tester.tap(find.byType(IconButton));
      await tester.pumpAndSettle();

      // Verify dialog is shown
      expect(find.text('Discard Changes?'), findsOneWidget);
      expect(
        find.text('You have unsaved changes. Are you sure you want to discard them?'),
        findsOneWidget,
      );
    });
  });
} 