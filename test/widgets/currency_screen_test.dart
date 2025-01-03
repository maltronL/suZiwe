import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/mockito.dart';
import 'package:suziwe/components/currency/rate_card.dart';
import 'package:suziwe/components/currency/rate_chart.dart';
import 'package:suziwe/components/currency/sheets/add_rate_sheet.dart';
import 'package:suziwe/components/currency/sheets/rate_details_sheet.dart';
import 'package:suziwe/screens/currency/currency_screen.dart';
import 'package:suziwe/providers/currency_providers.dart';

import '../helpers/firebase_mocks.dart';


class MockCurrencyNotifier extends StateNotifier<String> 
    with Mock {
  MockCurrencyNotifier(super.state);}

void main() {
  setUpAll(() async {
    setupFirebaseAuthMocks();
    await Firebase.initializeApp();
  });
  group('CurrencyScreen', () {
    late Map<String, double> testRates;

    setUp(() {
      testRates = {
        'USD': 5000.0,
        'GBP': 6000.0,
        'EUR': 5500.0,
        'ZAR': 300.0,
      };
    });

    testWidgets('displays currency selector and initial currency',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            selectedCurrencyProvider.overrideWith(
                    (ref) => 'USD'
            ),
            currencyRatesStreamProvider.overrideWith(
                  (ref) => Stream.value(testRates),
            ),
          ],
          child: const MaterialApp(
            home: CurrencyScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Verify currency selector is present
      expect(find.text('Select Currency'), findsOneWidget);
      expect(find.text('US Dollar'), findsOneWidget);

      // Verify available currencies
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();

      expect(find.text('British Pound'), findsOneWidget);
      expect(find.text('Euro'), findsOneWidget);
      expect(find.text('South African Rand'), findsOneWidget);
    });

    testWidgets('shows loading state when fetching rates',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            selectedCurrencyProvider.overrideWith(
              (ref) => 'USD'
            ),
            currencyRatesStreamProvider.overrideWith(
              (ref) => Stream.value(testRates),
            ),
          ],
          child: const MaterialApp(
            home: CurrencyScreen(),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('displays rate chart when data is available',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            selectedCurrencyProvider.overrideWith(
              (ref) => 'USD'
            ),
            currencyRatesStreamProvider.overrideWith(
              (ref) => Stream.value(testRates),
            ),
          ],
          child: const MaterialApp(
            home: CurrencyScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Verify chart is displayed
      expect(find.byType(RateChart), findsOneWidget);
    });

    testWidgets('handles date range selection', (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            selectedCurrencyProvider.overrideWith(
              (ref) => 'USD'
            ),
            currencyRatesStreamProvider.overrideWith(
              (ref) => Stream.value(testRates),
            ),
          ],
          child: const MaterialApp(
            home: CurrencyScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Tap date selectors
      await tester.tap(find.byIcon(Icons.calendar_today).first);
      await tester.pumpAndSettle();

      // Verify date picker is shown
      expect(find.byType(DatePickerDialog), findsOneWidget);
    });

    testWidgets('shows add rate sheet', (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            selectedCurrencyProvider.overrideWith(
              (ref) => 'USD'
            ),
            currencyRatesStreamProvider.overrideWith(
              (ref) => Stream.value(testRates),
            ),
          ],
          child: const MaterialApp(
            home: CurrencyScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Tap add button
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      // Verify add rate sheet is shown
      expect(find.byType(AddRateSheet), findsOneWidget);
    });

    testWidgets('shows rate details when tapping on rate card',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            selectedCurrencyProvider.overrideWith(
              (ref) => 'USD'
            ),
            currencyRatesStreamProvider.overrideWith(
              (ref) => Stream.value(testRates),
            ),
          ],
          child: const MaterialApp(
            home: CurrencyScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Tap on rate card
      await tester.tap(find.byType(RateCard));
      await tester.pumpAndSettle();

      // Verify rate details sheet is shown
      expect(find.byType(RateDetailsSheet), findsOneWidget);
    });

    testWidgets('handles refresh action', (WidgetTester tester) async {
      bool refreshCalled = false;

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            selectedCurrencyProvider.overrideWith(
                    (ref) => 'USD'
            ),
            currencyRatesStreamProvider.overrideWith(
                  (ref) => Stream.value(testRates),
            ),
          ],
          child: const MaterialApp(
            home: CurrencyScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Perform refresh
      await tester.drag(
        find.byType(RefreshIndicator), 
        const Offset(0, 300),
      );
      await tester.pumpAndSettle();

      expect(refreshCalled, true);
    });
  });
} 