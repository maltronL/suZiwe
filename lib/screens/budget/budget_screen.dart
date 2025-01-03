import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme.dart';
import '../../models/budget/budget_model.dart';
import '../../components/budget/budget_overview_card.dart';
import '../../components/budget/category_breakdown_chart.dart';
import '../../components/budget/transaction_list.dart';
import '../../components/common/custom_fab_menu.dart';
import '../../models/budget/transaction_model.dart';
import '../../providers/budget_providers.dart';

class BudgetScreen extends ConsumerStatefulWidget {
  const BudgetScreen({super.key});

  @override
  ConsumerState<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends ConsumerState<BudgetScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final budget = ref.watch(currentBudgetProvider);
    final transactions = ref.watch(transactionsProvider);
    final categoryLimits = ref.watch(categoryLimitsProvider);
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        title: const Text('Budget Manager'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Transactions'),
            Tab(text: 'Analytics'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () => _showMonthPicker(context),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/budget-settings'),
          ),
        ],
      ),
      body: budget.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Error: $error'),
              ElevatedButton(
                onPressed: () => ref.refresh(currentBudgetProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (budgetData) => TabBarView(
          controller: _tabController,
          children: [
            // Overview Tab
            RefreshIndicator(
              onRefresh: () async => ref.refresh(currentBudgetProvider),
              child: ListView(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                children: [
                  transactions.when(
                    data: (transactionList) => BudgetOverviewCard(
                      transactions: transactionList,
                      categoryLimits: categoryLimits,
                      onTransactionTap: (transaction) => 
                          _showTransactionDetails(context, transaction),
                    ),
                    loading: () => const CircularProgressIndicator(),
                    error: (error, _) => Text('Error: $error'),
                  ),
                  const SizedBox(height: 16),
                  transactions.when(
                    data: (transactionList) => CategoryBreakdownChart(
                      transactions: transactionList,
                      categoryLimits: categoryLimits,
                    ),
                    loading: () => const CircularProgressIndicator(),
                    error: (error, _) => Text('Error: $error'),
                  ),
                  const SizedBox(height: 16),
                  _buildQuickActions(),
                  const SizedBox(height: 16),
                  _buildSavingsGoals(budgetData),
                ],
              ),
            ),

            // Transactions Tab
            transactions.when(
              data: (transactionList) => TransactionList(
                transactions: transactionList,
                onTransactionTap: (transaction) => 
                    _showTransactionDetails(context, transaction),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),

            // Analytics Tab
            SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildMonthlyTrendChart(),
                  const SizedBox(height: 16),
                  _buildCategoryAnalysis(),
                  const SizedBox(height: 16),
                  _buildSavingsProgress(),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: CustomFabMenu(
        items: [
          CustomFabMenuItem(
            icon: Icons.add,
            label: 'Add Expense',
            onTap: () => Navigator.pushNamed(context, '/add-expense'), // TODO ACheck difference between Navigator.pushNamed and context.push,
          ),
          CustomFabMenuItem(
            icon: Icons.attach_money,
            label: 'Add Income',
            onTap: () => Navigator.pushNamed(context, '/add-income'),
          ),
          CustomFabMenuItem(
            icon: Icons.savings,
            label: 'Add Savings Goal',
            onTap: () => _showAddSavingsGoalDialog(context),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Actions',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildQuickActionButton(
                  icon: Icons.receipt_long,
                  label: 'Bills',
                  onTap: () => Navigator.pushNamed(context, '/bills'),
                ),
                _buildQuickActionButton(
                  icon: Icons.shopping_cart,
                  label: 'Shopping',
                  onTap: () => Navigator.pushNamed(context, '/shopping'),
                ),
                _buildQuickActionButton(
                  icon: Icons.analytics,
                  label: 'Reports',
                  onTap: () => Navigator.pushNamed(context, '/reports'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSavingsGoals(Budget? budget) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Savings Goals',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/savings-goals'),
                  child: const Text('View All'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Add savings goals list here
          ],
        ),
      ),
    );
  }

//TODO
  void _showMonthPicker(BuildContext context) {
    // Implement month picker dialog
  }

  void _showTransactionDetails(BuildContext context, Transaction transaction) {
    // Implement transaction details dialog
  }

  void _showAddSavingsGoalDialog(BuildContext context) {
    // Implement add savings goal dialog
  }

  Widget _buildMonthlyTrendChart() {
    // Implement monthly trend chart
    return const Card(
      elevation: 2,
      child: SizedBox(
        height: 200,
        child: Center(child: Text('Monthly Trend Chart')),
      ),
    );
  }

  Widget _buildCategoryAnalysis() {
    // Implement category analysis
    return const Card(
      elevation: 2,
      child: SizedBox(
        height: 200,
        child: Center(child: Text('Category Analysis')),
      ),
    );
  }

  Widget _buildSavingsProgress() {
    // Implement savings progress
    return const Card(
      elevation: 2,
      child: SizedBox(
        height: 200,
        child: Center(child: Text('Savings Progress')),
      ),
    );
  }
}