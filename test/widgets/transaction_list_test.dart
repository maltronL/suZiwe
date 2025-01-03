import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suziwe/components/budget/transaction_list.dart';
import 'package:suziwe/models/budget/transaction_model.dart';

import '../helpers/firebase_mocks.dart';

void main() {
  setUpAll(() async {
    setupFirebaseAuthMocks();
    await Firebase.initializeApp();
  });
  group('TransactionList', () {
    late List<Transaction> testTransactions;

    setUp(() {
      testTransactions = [
        Transaction(
          id: '1',
          userId: 'test-user',
          amount: 100.0,
          category: 'Food',
          date: DateTime(2024, 1, 1),
          description: 'Groceries',
          location: 'Store A',
        ),
        Transaction(
          id: '2',
          userId: 'test-user',
          amount: -50.0,
          category: 'Transport',
          date: DateTime(2024, 1, 2),
        ),
      ];
    });

    testWidgets('displays empty state when no transactions',
            (WidgetTester tester) async {
          await tester.pumpWidget(
            MaterialApp(
              home: Scaffold(
                body: TransactionList(
                  transactions: const [],
                  onTransactionTap: (_) {},
                ),
              ),
            ),
          );

          expect(find.text('No transactions yet'), findsOneWidget);
        });

    testWidgets('displays list of transactions', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TransactionList(
              transactions: testTransactions,
              onTransactionTap: (_) {},
            ),
          ),
        ),
      );

      // Verify transactions are displayed
      expect(find.text('Groceries'), findsOneWidget);
      expect(find.text('description'), findsOneWidget); // For transaction without description
      expect(find.text('Food'), findsOneWidget);
      expect(find.text('Transport'), findsOneWidget);
      expect(find.text('\$100.00'), findsOneWidget);
      expect(find.text('\$50.00'), findsOneWidget);
      expect(find.text('2024-01-01'), findsOneWidget);
      expect(find.text('2024-01-02'), findsOneWidget);
    });

    testWidgets('handles transaction tap', (WidgetTester tester) async {
      Transaction? tappedTransaction;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TransactionList(
              transactions: testTransactions,
              onTransactionTap: (transaction) {
                tappedTransaction = transaction;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Groceries'));
      await tester.pumpAndSettle();

      expect(tappedTransaction, equals(testTransactions[0]));
    });

    testWidgets('displays correct icons and colors', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TransactionList(
              transactions: testTransactions,
              onTransactionTap: (_) {},
            ),
          ),
        ),
      );

      // Positive amount should be green
      final greenIcon = find.byWidgetPredicate((widget) =>
      widget is Icon &&
          widget.color == Colors.green
      );
      expect(greenIcon, findsOneWidget);

      // Negative amount should be red
      final redIcon = find.byWidgetPredicate((widget) =>
      widget is Icon &&
          widget.color == Colors.red
      );
      expect(redIcon, findsOneWidget);
    });
  });
}