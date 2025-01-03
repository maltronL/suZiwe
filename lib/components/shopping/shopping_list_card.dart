import 'package:flutter/material.dart';
import '../../models/shopping/shopping_item.dart';
import '../../screens/shopping/shopping_list_screen.dart';

class ShoppingListCard extends StatelessWidget {
  final List<ShoppingItem> items;
  final Function(ShoppingItem) onItemUpdated;

  const ShoppingListCard({
    super.key,
    required this.items,
    required this.onItemUpdated,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Card(
        elevation: 4,
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('No items in shopping list'),
        ),
      );
    }

    return Card(
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: const Text(
              'Shopping List',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => ShoppingListScreen(
                      items: items,
                      onItemUpdated: onItemUpdated,
                    ),
                  ),
                );
              },
              child: const Text('See All'),
            ),
          ),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length > 5 ? 5 : items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  leading: _getPriorityIcon(item.priority),
                  title: Text(
                    item.name,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '${item.currency} ${item.estimatedPrice.toStringAsFixed(2)}',
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Checkbox(
                    value: item.isPurchased,
                    onChanged: (value) {
                      if (value != null) {
                        final updatedItem = item.copyWith(isPurchased: value);
                        onItemUpdated(updatedItem);
                      }
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _getPriorityIcon(Priority priority) {
    final IconData icon;
    final Color color;
    
    switch (priority) {
      case Priority.high:
        icon = Icons.priority_high;
        color = Colors.red;
      case Priority.medium:
        icon = Icons.flag;
        color = Colors.orange;
      case Priority.low:
        icon = Icons.low_priority;
        color = Colors.green;
    }

    return Icon(icon, color: color);
  }
}