import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/budget/transaction_model.dart';
import '../../providers/budget_providers.dart';
import '../../app/theme.dart';

class BudgetOverviewCard extends ConsumerWidget {
  const BudgetOverviewCard({
    super.key,
    required this.transactions,
    required this.categoryLimits,
    required this.onTransactionTap,
  });

  final List<Transaction> transactions;
  final Map<String, double> categoryLimits;
  final Function(Transaction) onTransactionTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalBudget = ref.watch(budgetBalanceProvider);
    final progress = ref.watch(budgetProgressProvider);

    return Card(
      elevation: 2,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Budget Overview',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 16),
            _buildProgressBar(progress),
            const SizedBox(height: 16),
            _buildBudgetSummary(totalBudget),
            const SizedBox(height: 16),
            _buildCategoryList(),
            if (transactions.isNotEmpty) ...[
              const SizedBox(height: 16),
              _buildRecentTransactions(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar(double progress) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Budget Progress',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey[200],
          valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.secondaryColor),
        ),
        const SizedBox(height: 4),
        Text(
          '${(progress * 100).toStringAsFixed(1)}% used',
          style: TextStyle(
            color: progress > 0.9 ? Colors.red : Colors.grey[600],
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildBudgetSummary(double totalBudget) {
    final totalSpent = transactions.fold<double>(
      0,
      (sum, transaction) => sum + transaction.amount,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildSummaryItem('Total Budget', totalBudget, Colors.green),
        _buildSummaryItem('Spent', totalSpent, Colors.red),
        _buildSummaryItem(
          'Remaining',
          totalBudget - totalSpent,
          (totalBudget - totalSpent) < 0 ? Colors.red : Colors.blue,
        ),
      ],
    );
  }

  Widget _buildSummaryItem(String label, double amount, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Category Limits',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 8),
        ...categoryLimits.entries.map((entry) {
          final spent = transactions
              .where((t) => t.category == entry.key)
              .fold<double>(0, (sum, t) => sum + t.amount);
          final progress = spent / entry.value;

          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _buildCategoryProgress(
              entry.key,
              progress,
              spent,
              entry.value,
            ),
          );
        }),
      ],
    );
  }

  Widget _buildCategoryProgress(
    String category,
    double progress,
    double spent,
    double limit,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              category,
              style: const TextStyle(fontSize: 12),
            ),
            Text(
              '\$${spent.toStringAsFixed(2)} / \$${limit.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 12,
                color: progress > 1 ? Colors.red : Colors.grey[600],
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: progress.clamp(0, 1),
          backgroundColor: Colors.grey[200],
          valueColor: AlwaysStoppedAnimation<Color>(
            progress > 1 ? Colors.red : AppTheme.secondaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildRecentTransactions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Transactions',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 8),
        ...transactions.take(3).map((transaction) => ListTile(
          onTap: () => onTransactionTap(transaction),
          leading: Icon(
            Icons.payment,
            color: transaction.amount < 0 ? Colors.red : Colors.green,
          ),
          title: Text(transaction.description ?? 'No Description'),
          subtitle: Text(transaction.category),
          trailing: Text(
            '\$${transaction.amount.abs().toStringAsFixed(2)}',
            style: TextStyle(
              color: transaction.amount < 0 ? Colors.red : Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
        )),
      ],
    );
  }
} 