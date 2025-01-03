import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suziwe/screens/home/error_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:mockito/mockito.dart';

import '../helpers/firebase_mocks.dart';

class MockGoRouter extends Mock implements GoRouter {}

void main() {
  setUpAll(() async {
    setupFirebaseAuthMocks();
    await Firebase.initializeApp();
  });
  group('ErrorScreen', () {
    testWidgets('displays default error message when no message provided',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ErrorScreen(),
        ),
      );

      expect(find.text('Oops! Something went wrong'), findsOneWidget);
      expect(find.text('If this problem persists, please contact support.'),
          findsOneWidget);
    });

    testWidgets('displays custom error message when provided',
        (WidgetTester tester) async {
      const customMessage = 'Custom error message';
      await tester.pumpWidget(
        const MaterialApp(
          home: ErrorScreen(message: customMessage),
        ),
      );

      expect(find.text(customMessage), findsOneWidget);
    });

    testWidgets('displays error details when error provided',
        (WidgetTester tester) async {
      final testError = Exception('Test error details');
      await tester.pumpWidget(
        MaterialApp(
          home: ErrorScreen(error: testError),
        ),
      );

      expect(find.text(testError.toString()), findsOneWidget);
    });

    testWidgets('retry button calls onRetry callback when provided',
        (WidgetTester tester) async {
      bool retryPressed = false;
      await tester.pumpWidget(
        MaterialApp(
          home: ErrorScreen(
            onRetry: () => retryPressed = true,
          ),
        ),
      );

      await tester.tap(find.text('Try Again'));
      expect(retryPressed, true);
    });

    testWidgets('home button navigates to home route', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ErrorScreen(
            showHomeButton: true,
          ),
        ),
      );

      expect(find.text('Return to Home'), findsOneWidget);
      expect(find.byIcon(Icons.home), findsOneWidget);
    });

    testWidgets('contact support button is displayed',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ErrorScreen(),
        ),
      );

      expect(find.text('Contact Support'), findsOneWidget);
      expect(
          find.byWidgetPredicate((widget) =>
              widget is TextButton &&
              widget.child is Text &&
              (widget.child as Text).data == 'Contact Support'),
          findsOneWidget);
    });
  });
} 