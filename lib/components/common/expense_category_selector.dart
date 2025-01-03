import 'package:flutter/material.dart';


class ExpenseCategorySelector extends StatelessWidget {
  final String? selectedCategory;
  final ValueChanged<String?> onChanged;
  final String? errorText;

  const ExpenseCategorySelector({
    super.key,
    required this.selectedCategory,
    required this.onChanged,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final categories = ['Food', 'Transport', 'Entertainment', 'Shopping', 'Other'];
    // TODO SHOULD ALLOW ALSO INPUT OF EXPENSE
    return DropdownButtonFormField<String>(
      value: selectedCategory,
      items: categories.map((String category) {
        return DropdownMenuItem<String>(
          value: category,
          child: Text(category),
        );
      }).toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: 'Category',
        errorText: errorText,
      ),
    );
  }
} 