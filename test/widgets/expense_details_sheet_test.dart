import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suziwe/components/expense/expense_details_sheet.dart';
import 'package:suziwe/models/expense.dart';

import '../helpers/firebase_mocks.dart';

void main() {
  setUpAll(() async {
    setupFirebaseAuthMocks();
    await Firebase.initializeApp();
  });
  group('ExpenseDetailsSheet', () {
    final testExpense = Expense(
      id: 'test-id',
      amount: 100.0,
      category: 'Food',
      date: DateTime(2024, 1, 1),
    );

    testWidgets('should display expense details', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ExpenseDetailsSheet(
            expense: testExpense,
          ),
        ),
      ));

      // Verify expense details are displayed
      expect(find.text('Expense Details'), findsOneWidget);
      expect(find.text('100.0'), findsOneWidget);
      expect(find.text('Food'), findsOneWidget);
      expect(find.text('1/1/2024'), findsOneWidget);
    });

    testWidgets('should call onEdit when edit button is tapped',
        (WidgetTester tester) async {
      bool editCalled = false;

      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ExpenseDetailsSheet(
            expense: testExpense,
            onEdit: () => editCalled = true,
          ),
        ),
      ));

      await tester.tap(find.byIcon(Icons.edit));
      await tester.pumpAndSettle();

      expect(editCalled, true);
    });

    testWidgets('should show delete confirmation dialog',
        (WidgetTester tester) async {
      bool deleteCalled = false;

      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ExpenseDetailsSheet(
            expense: testExpense,
            onDelete: () => deleteCalled = true,
          ),
        ),
      ));

      // Tap delete button
      await tester.tap(find.byIcon(Icons.delete));
      await tester.pumpAndSettle();

      // Verify confirmation dialog is shown
      expect(find.text('Delete Expense?'), findsOneWidget);
      expect(find.text('This action cannot be undone.'), findsOneWidget);

      // Confirm deletion
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(deleteCalled, true);
    });
  });
} 