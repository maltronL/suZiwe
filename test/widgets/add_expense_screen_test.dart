import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/mockito.dart';
import 'package:suziwe/components/common/custom_date_picker.dart';
import 'package:suziwe/components/common/expense_category_selector.dart';
import 'package:suziwe/components/currency/currency_selector.dart';
import 'package:suziwe/screens/expense/add_expense_screen.dart';
import 'package:suziwe/services/budget_service.dart';
import 'package:suziwe/providers/budget_providers.dart';
import 'package:suziwe/models/budget/transaction_model.dart' as budget_transaction;
import '../helpers/firebase_mocks.dart';


class MockBudgetService extends Mock implements BudgetService {}

void main() {
  setUpAll(() async {
    setupFirebaseAuthMocks();
    await Firebase.initializeApp();
  });
  group('AddExpenseScreen', () {
    late MockBudgetService mockBudgetService;

    setUp(() {
      mockBudgetService = MockBudgetService();
    });

    testWidgets('should validate and submit expense form',
            (WidgetTester tester) async {
          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                budgetServiceProvider.overrideWithValue(mockBudgetService),
              ],
              child: const MaterialApp(
                home: AddExpenseScreen(),
              ),
            ),
          );

          // Verify form elements are present
          expect(find.byType(TextFormField), findsNWidgets(2));
          expect(find.byType(ExpenseCategorySelector), findsOneWidget);
          expect(find.byType(CustomDatePicker), findsOneWidget);

          // Enter form data
          await tester.enterText(
              find.widgetWithText(TextFormField, 'Amount'),
              '100'
          );

          // Select category
          await tester.tap(find.byType(ExpenseCategorySelector));
          await tester.pumpAndSettle();
          await tester.tap(find.text('Food').last);
          await tester.pumpAndSettle();

          // Submit form
          await tester.tap(find.text('Add Expense'));
          await tester.pumpAndSettle();

          // Verify submission with a concrete Transaction object
          verify(mockBudgetService.addTransaction(budget_transaction.Transaction(
            id: 'test-id',
            userId: 'test-user',
            amount: 100.0,
            category: 'Food',
            date: DateTime.now(),
            currency: 'ZWL',
          ))).called(1);
            });

    testWidgets('should show validation errors', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: AddExpenseScreen(),
          ),
        ),
      );

      // Try to submit empty form
      await tester.tap(find.text('Add Expense'));
      await tester.pumpAndSettle();

      // Verify validation errors
      expect(find.text('Please enter an amount'), findsOneWidget);
      expect(find.text('Please select a category'), findsOneWidget);
    });

    testWidgets('should handle currency conversion', (WidgetTester tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: AddExpenseScreen(),
          ),
        ),
      );

      // Enter amount
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Amount'), 
        '100'
      );

      // Change currency
      await tester.tap(find.byType(CurrencySelector));
      await tester.pumpAndSettle();
      await tester.tap(find.text('USD').last);
      await tester.pumpAndSettle();

      // Verify ZWL equivalent is shown
      expect(find.textContaining('ZWL'), findsOneWidget);
    });
  });
} 