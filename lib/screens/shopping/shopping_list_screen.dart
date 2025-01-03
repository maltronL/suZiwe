import 'package:flutter/material.dart';
import '../../models/shopping/shopping_item.dart';

class ShoppingListScreen extends StatelessWidget {
  final List<ShoppingItem> items;
  final Function(ShoppingItem) onItemUpdated;

  const ShoppingListScreen({
    super.key,
    required this.items,
    required this.onItemUpdated,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping List'),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            leading: _getPriorityIcon(item.priority),
            title: Text(item.name),
            subtitle: Text('${item.currency} ${item.estimatedPrice.toStringAsFixed(2)}'),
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