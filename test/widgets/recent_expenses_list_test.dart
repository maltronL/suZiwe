import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suziwe/components/shopping/recent_expenses_list.dart';
import 'package:suziwe/models/dashboard/recent_expense.dart';

import '../helpers/firebase_mocks.dart';

void main() {
  setUpAll(() async {
    setupFirebaseAuthMocks();
    await Firebase.initializeApp();
  });
  group('RecentExpensesList', () {
    final testExpenses = [
      RecentExpense(
        id: '1',
        category: 'Food',
        amount: 100.0,
        date: DateTime.now(),
        currency: 'ZWL',
      ),
      RecentExpense(
        id: '2',
        category: 'Transport',
        amount: 50.0,
        date: DateTime.now(),
        currency: 'ZWL',
      ),
    ];

    testWidgets('should display list of expenses', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: CustomScrollView(
            slivers: [
              RecentExpensesList(
                expenses: testExpenses,
              ),
            ],
          ),
        ),
      ));

      // Verify expenses are displayed
      expect(find.text('Food'), findsOneWidget);
      expect(find.text('Transport'), findsOneWidget);
      expect(find.text('ZWL 100.00'), findsOneWidget);
      expect(find.text('ZWL 50.00'), findsOneWidget);
    });

    testWidgets('should show empty state when no expenses',
        (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
          body: CustomScrollView(
            slivers: [
              RecentExpensesList(
                expenses: [],
              ),
            ],
          ),
        ),
      ));

      expect(find.text('No recent expenses'), findsOneWidget);
    });

    testWidgets('should call onTap callback', (WidgetTester tester) async {
      RecentExpense? tappedExpense;

      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: CustomScrollView(
            slivers: [
              RecentExpensesList(
                expenses: testExpenses,
                onTap: (expense) => tappedExpense = expense,
              ),
            ],
          ),
        ),
      ));

      // Tap the first expense
      await tester.tap(find.text('Food'));
      await tester.pumpAndSettle();

      expect(tappedExpense?.id, '1');
      expect(tappedExpense?.category, 'Food');
    });
  });
} 