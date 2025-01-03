import 'package:flutter/material.dart';
import '../../models/dashboard/recent_expense.dart';

class RecentExpensesList extends StatelessWidget {
  final List<RecentExpense> expenses;
  final Function(RecentExpense)? onTap;

  const RecentExpensesList({
    super.key,
    required this.expenses,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (expenses.isEmpty) {
      return const SliverToBoxAdapter(
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('No recent expenses'),
          ),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final expense = expenses[index];
          return ListTile(
            leading: CircleAvatar(
              child: Icon(_getCategoryIcon(expense.category)),
            ),
            title: Text(expense.category),
            subtitle: Text(
              _formatDate(expense.date),
            ),
            trailing: Text(
              '${expense.currency} ${expense.amount.toStringAsFixed(2)}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: onTap != null ? () => onTap!(expense) : null,
          );
        },
        childCount: expenses.length,
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return Icons.restaurant;
      case 'transport':
        return Icons.directions_car;
      case 'shopping':
        return Icons.shopping_cart;
      case 'utilities':
        return Icons.power;
      case 'entertainment':
        return Icons.movie;
      default:
        return Icons.attach_money;
    }
  }
}
