import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:go_router/go_router.dart';
import 'package:suziwe/components/budget/budget_summary_card.dart';
import 'package:suziwe/components/currency/currency_rates_card.dart';
import 'package:suziwe/components/expense/expense_details_sheet.dart';
import 'package:suziwe/screens/home/home_screen.dart';
import 'package:suziwe/providers/dashboard_provider.dart';
import 'package:suziwe/providers/currency_providers.dart';
import 'package:suziwe/models/dashboard/dashboard_state.dart';
import 'package:suziwe/models/dashboard/recent_expense.dart';

import '../helpers/firebase_mocks.dart';

class MockGoRouter extends Mock implements GoRouter {}

class MockDashboardNotifier extends DashboardNotifier with Mock {
  bool refreshCalled = false;

  @override
  AsyncValue<DashboardState> get state => _state;
  late AsyncValue<DashboardState> _state;

  MockDashboardNotifier(AsyncValue<DashboardState> initialState) : super() {
    _state = initialState;
  }

  @override
  Future<void> loadDashboardData() async {
    refreshCalled = true;
  }
}

void main() {
  setUpAll(() async {
    setupFirebaseAuthMocks();
    await Firebase.initializeApp();
  });
  group('HomeScreen', () {
    late DashboardState testDashboardData;
    late Map<String, double> testCurrencyRates;

    setUp(() {
      testDashboardData = DashboardState(
        monthlyBudget: 1000.0,
        monthlySpent: 500.0,
        recentExpenses: [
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
        ],
      );

      testCurrencyRates = {
        'USD': 5000.0,
        'GBP': 6000.0,
      };
    });

    testWidgets('displays loading state initially',
            (WidgetTester tester) async {
          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                dashboardProvider.overrideWith(
                        (ref) => MockDashboardNotifier(const AsyncValue.loading())
                ),
              ],
              child: const MaterialApp(
                home: HomeScreen(),
              ),
            ),
          );

          expect(find.byType(CircularProgressIndicator), findsOneWidget);
        });

    testWidgets('displays dashboard data when loaded',
            (WidgetTester tester) async {
          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                dashboardProvider.overrideWith(
                        (ref) => MockDashboardNotifier(AsyncValue.data(testDashboardData))
                ),
                currencyRatesStreamProvider.overrideWith(
                      (ref) => Stream.value(testCurrencyRates),
                ),
              ],
              child: const MaterialApp(
                home: HomeScreen(),
              ),
            ),
          );

          await tester.pumpAndSettle();

          expect(find.byType(BudgetSummaryCard), findsOneWidget);
          expect(find.text('Monthly Budget'), findsOneWidget);
          expect(find.byType(CurrencyRatesCard), findsOneWidget);
          expect(find.text('Recent Expenses'), findsOneWidget);
          expect(find.text('Food'), findsOneWidget);
          expect(find.text('Transport'), findsOneWidget);
        });

    testWidgets('handles refresh action', (WidgetTester tester) async {
      final mockNotifier = MockDashboardNotifier(AsyncValue.data(testDashboardData));

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            dashboardProvider.overrideWith((ref) => mockNotifier),
            currencyRatesStreamProvider.overrideWith(
                  (ref) => Stream.value(testCurrencyRates),
            ),
          ],
          child: const MaterialApp(
            home: HomeScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();
      await tester.drag(find.byType(RefreshIndicator), const Offset(0, 300));
      await tester.pumpAndSettle();

      expect(mockNotifier.refreshCalled, true);
    });

    testWidgets('shows error state with retry option',
            (WidgetTester tester) async {
          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                dashboardProvider.overrideWith(
                        (ref) => MockDashboardNotifier(
                        const AsyncValue.error('Test error', StackTrace.empty)
                    )
                ),
              ],
              child: const MaterialApp(
                home: HomeScreen(),
              ),
            ),
          );

          await tester.pumpAndSettle();

          expect(find.text('Error: Test error'), findsOneWidget);
          expect(find.text('Retry'), findsOneWidget);
          await tester.tap(find.text('Retry'));
          await tester.pumpAndSettle();
        });

    testWidgets('navigates to correct screens from bottom navigation',
            (WidgetTester tester) async {
          final mockGoRouter = MockGoRouter();

          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                dashboardProvider.overrideWith(
                        (ref) => MockDashboardNotifier(AsyncValue.data(testDashboardData))
                ),
              ],
              child: MaterialApp(
                home: InheritedGoRouter(
                  goRouter: mockGoRouter,
                  child: const HomeScreen(),
                ),
              ),
            ),
          );

          await tester.pumpAndSettle();

          await tester.tap(find.byIcon(Icons.shopping_cart));
          verify(mockGoRouter.push('/shopping')).called(1);

          await tester.tap(find.byIcon(Icons.currency_exchange));
          verify(mockGoRouter.push('/currency')).called(1);

          await tester.tap(find.byIcon(Icons.analytics));
          verify(mockGoRouter.push('/budget')).called(1);
        });

    testWidgets('shows expense details when tapping recent expense',
            (WidgetTester tester) async {
          await tester.pumpWidget(
            ProviderScope(
              overrides: [
                dashboardProvider.overrideWith(
                        (ref) => MockDashboardNotifier(AsyncValue.data(testDashboardData))
                ),
              ],
              child: const MaterialApp(
                home: HomeScreen(),
              ),
            ),
          );

          await tester.pumpAndSettle();

          await tester.tap(find.text('Food').first);
          await tester.pumpAndSettle();

          expect(find.byType(ExpenseDetailsSheet), findsOneWidget);
        });
  });
}