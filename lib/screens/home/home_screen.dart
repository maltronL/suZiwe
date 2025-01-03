import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme.dart';
import '../../components/budget/budget_summary_card.dart';
import '../../components/currency/currency_alert_banner.dart';
import '../../components/currency/currency_rates_card.dart';
import '../../components/shopping/recent_expenses_list.dart';
import '../../models/expense.dart';
import '../../providers/dashboard_provider.dart';
import '../../components/expense/expense_details_sheet.dart';
import '../../providers/currency_providers.dart';
import '../../utils/expense_converter.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(dashboardProvider.notifier).loadDashboardData();
      ref.invalidate(currencyRatesStreamProvider);
    });
  }

  @override
  Widget build(BuildContext context) {
    final dashboardState = ref.watch(dashboardProvider);
    final currencyRates = ref.watch(currencyRatesStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'suZiwe',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () => _showNotifications(context),
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () =>context.push('/profile'),
          ),
        ],
      ),
      body: dashboardState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Error: $error'),
              ElevatedButton(
                onPressed: () {
                  ref.refresh(dashboardProvider);
                  ref.invalidate(currencyRatesStreamProvider);
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (dashboard) => RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(currencyRatesStreamProvider);
            await ref.read(dashboardProvider.notifier).loadDashboardData();
          },
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Currency Rate Alert Banner
                      currencyRates.when(
                        data: (rates) {
                          if (rates.isNotEmpty && _hasSignificantChange(rates)) {
                            return Column(
                              children: [
                                CurrencyAlertBanner(rates: rates),
                                const SizedBox(height: 16),
                              ],
                            );
                          }
                          return const SizedBox.shrink();
                        },
                        loading: () => const SizedBox.shrink(),
                        error: (_, __) => const SizedBox.shrink(),
                      ),
                      
                      // Budget Overview
                      BudgetSummaryCard(
                        monthlyBudget: dashboard.monthlyBudget,
                        monthlySpent: dashboard.monthlySpent,
                        currency: currencyRates.when(
                          data: (rates) => rates['USD']?.toString() ?? 'USD',
                          loading: () => 'USD',
                          error: (_, __) => 'USD',
                        ),
                        onTap: () => context.push('/budget'),
                      ),
                      const SizedBox(height: 16),

                      // Live Currency Rates
                      currencyRates.when(
                        data: (rates) => CurrencyRatesCard(
                          rates: rates,
                          lastUpdated: DateTime.now(),
                          onTap: () => context.push( '/currency'),
                        ),
                        loading: () => const Center(child: CircularProgressIndicator()),
                        error: (_, __) => const Text('Failed to load rates'),
                      ),
                      const SizedBox(height: 16),

                      // Recent Expenses Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Recent Expenses',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton(
                            onPressed: () => context.push( '/recent-expenses'),
                            child: const Text('View All'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              // Recent Expenses List
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                sliver: RecentExpensesList(
                  expenses: dashboard.recentExpenses,
                  onTap: (recentExpense) => _showExpenseDetails(
                    context, 
                    ExpenseConverter.fromRecentExpense(recentExpense)
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddExpenseDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Expense'),
        backgroundColor: AppTheme.secondaryColor,
      ),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart),
            label: 'Shopping',
          ),
          NavigationDestination(
            icon: Icon(Icons.currency_exchange),
            label: 'Currency',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics),
            label: 'Budget',
          ),
        ],
        onDestinationSelected: (index) {
          switch (index) {
            case 1:
              context.push( '/shopping');
              break;
            case 2:
              context.push( '/currency');
              break;
            case 3:
              context.push( '/budget');
              break;
          }
        },
      ),
    );
  }

  void _showNotifications(BuildContext context) {
    context.push( '/notifications');
  }

  void _showExpenseDetails(BuildContext context, Expense expense) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => ExpenseDetailsSheet(
        expense: expense,
        onEdit: () {
          context.pop();
          Navigator.pushNamed(
            context,
            '/edit-expense',
            arguments: expense,
          );
        },
        onDelete: () async {
          // Implement delete functionality
          context.pop();
        },
      ),
    );
  }

  void _showAddExpenseDialog(BuildContext context) {
    context.push( '/add-expense');
  }

  bool _hasSignificantChange(Map<String, double> rates) {
    // Implement your logic to determine significant changes
    // For example, check if any rate has changed by more than 5%
    return false;
  }
}