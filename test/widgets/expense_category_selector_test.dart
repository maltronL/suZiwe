import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suziwe/components/common/expense_category_selector.dart';

import '../helpers/firebase_mocks.dart';

void main() {
  setUpAll(() async {
    setupFirebaseAuthMocks();
    await Firebase.initializeApp();
  });

  group('ExpenseCategorySelector', () {
    testWidgets('should display categories', (WidgetTester tester) async {
      String? selectedCategory = 'Food';

      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ExpenseCategorySelector(
            selectedCategory: selectedCategory,
            onChanged: (category) {
              selectedCategory = category;
            },
          ),
        ),
      ));

      // Verify the dropdown button is displayed
      expect(find.byType(DropdownButtonFormField<String>), findsOneWidget);

      // Verify the selected category is displayed
      expect(find.text('Food'), findsOneWidget);

      // Open the dropdown
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();

      // Verify all categories are displayed
      expect(find.text('Transport'), findsOneWidget);
      expect(find.text('Entertainment'), findsOneWidget);
      expect(find.text('Shopping'), findsOneWidget);
      expect(find.text('Other'), findsOneWidget);

      // Select a new category
      await tester.tap(find.text('Transport').last);
      await tester.pumpAndSettle();

      // Verify the callback was called with the new value
      expect(selectedCategory, 'Transport');
    });

    testWidgets('should show error text when provided', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ExpenseCategorySelector(
            selectedCategory: null,
            onChanged: (_) {},
            errorText: 'Please select a category',
          ),
        ),
      ));

      // Verify error message is displayed
      expect(find.text('Please select a category'), findsOneWidget);
    });

    testWidgets('should handle null selection', (WidgetTester tester) async {
      String? selectedCategory = 'Food';

      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ExpenseCategorySelector(
            selectedCategory: selectedCategory,
            onChanged: (category) {
              selectedCategory = category;
            },
          ),
        ),
      ));

      // Open the dropdown
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();

      // Verify we can select null if enabled
      expect(find.byType(DropdownButtonFormField<String>), findsOneWidget);
    });
  });
}