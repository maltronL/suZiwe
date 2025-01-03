import 'package:flutter/material.dart';

import '../../models/budget/transaction_model.dart';

class CategoryBreakdownChart extends StatelessWidget {
  final List<Transaction> transactions;
  final Map<String, double> categoryLimits;

  const CategoryBreakdownChart({
    super.key,
    required this.transactions,
    required this.categoryLimits,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Category Breakdown',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: _buildChart(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChart() {
    // TODO: Implement actual chart visualization
    return const Center(
      child: Text('Category Breakdown Chart Coming Soon'),
    );
  }
} 