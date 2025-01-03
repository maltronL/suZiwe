import 'package:flutter/material.dart';
import '../../app/theme.dart';

class BudgetSummaryCard extends StatelessWidget {
  final double monthlyBudget;
  final double monthlySpent;
  final String currency;
  final VoidCallback onTap;

  const BudgetSummaryCard({
    super.key,
    required this.monthlyBudget,
    required this.monthlySpent,
    required this.currency,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final progress = monthlySpent / monthlyBudget;
    final remaining = monthlyBudget - monthlySpent;

    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Monthly Budget',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation<Color>(
                  progress > 0.9 ? Colors.red : AppTheme.primaryColor,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildAmountColumn('Spent', monthlySpent, currency),
                  _buildAmountColumn('Remaining', remaining, currency),
                  _buildAmountColumn('Total', monthlyBudget, currency),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAmountColumn(String label, double amount, String currency) {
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
          '$currency ${amount.toStringAsFixed(2)}',
          style: TextStyle(
            color: amount < 0 ? Colors.red : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}