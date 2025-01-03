import 'package:flutter/material.dart';
import '../../models/dashboard/dashboard_state.dart';

import '../shopping/recent_expenses_list.dart';
import '../shopping/shopping_list_card.dart';

class DashboardView extends StatelessWidget {
  final DashboardState dashboard;

  const DashboardView({
    super.key,
    required this.dashboard,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Balance Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Balance',
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  '\$${dashboard.totalBalance.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Recent Expenses
        if (dashboard.recentExpenses.isNotEmpty) ...[
          const Text(
            'Recent Expenses',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          RecentExpensesList(expenses: dashboard.recentExpenses),
          const SizedBox(height: 16),
        ],

        // Shopping List
        if (dashboard.shoppingList.isNotEmpty) ...[
          const Text(
            'Shopping List',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          ShoppingListCard(
            items: dashboard.shoppingList,
            onItemUpdated: (_) {}, // Implement if needed
          ),
        ],
      ],
    );
  }
} 