import 'package:flutter/material.dart';

/// Utility class to manage category icons throughout the app
class CategoryIcons {
  // Private constructor to prevent instantiation
  CategoryIcons._();

  /// Map of category names to their corresponding icons
  static const Map<String, IconData> _categoryIcons = {
    // Income Categories
    'Salary': Icons.work,
    'Business': Icons.business,
    'Investments': Icons.trending_up,
    'Freelance': Icons.computer,
    'Rental': Icons.house,
    'Other Income': Icons.attach_money,

    // Expense Categories
    'Food & Dining': Icons.restaurant,
    'Groceries': Icons.shopping_cart,
    'Transportation': Icons.directions_car,
    'Utilities': Icons.power,
    'Housing': Icons.home,
    'Healthcare': Icons.local_hospital,
    'Education': Icons.school,
    'Entertainment': Icons.movie,
    'Shopping': Icons.shopping_bag,
    'Personal Care': Icons.face,
    'Clothing': Icons.checkroom,
    'Insurance': Icons.security,
    'Savings': Icons.savings,
    'Debt Payment': Icons.credit_card,
    'Charity': Icons.volunteer_activism,
    'Family': Icons.family_restroom,
    'Pets': Icons.pets,
    'Travel': Icons.flight,
    'Technology': Icons.devices,
    'Sports': Icons.sports_soccer,
    'Miscellaneous': Icons.more_horiz,
  };

  /// Get icon data for a given category
  static IconData getIconData(String category) {
    return _categoryIcons[category] ?? Icons.category;
  }

  /// Get all available categories
  static List<String> getAllCategories() {
    return _categoryIcons.keys.toList();
  }

  /// Get expense categories only
  static List<String> getExpenseCategories() {
    return _categoryIcons.keys
        .where((category) => !_incomeCategories.contains(category))
        .toList();
  }

  /// Get income categories only
  static List<String> getIncomeCategories() {
    return _incomeCategories;
  }

  /// List of income categories
  static const List<String> _incomeCategories = [
    'Salary',
    'Business',
    'Investments',
    'Freelance',
    'Rental',
    'Other Income',
  ];

  /// Get category color
  static Color getCategoryColor(String category) {
    return _categoryColors[category] ?? Colors.grey;
  }

  /// Map of category names to their corresponding colors
  static const Map<String, Color> _categoryColors = {
    // Income Categories
    'Salary': Color(0xFF4CAF50),
    'Business': Color(0xFF2196F3),
    'Investments': Color(0xFF9C27B0),
    'Freelance': Color(0xFF00BCD4),
    'Rental': Color(0xFF795548),
    'Other Income': Color(0xFF607D8B),

    // Expense Categories
    'Food & Dining': Color(0xFFFF5722),
    'Groceries': Color(0xFF8BC34A),
    'Transportation': Color(0xFF3F51B5),
    'Utilities': Color(0xFFFFC107),
    'Housing': Color(0xFF009688),
    'Healthcare': Color(0xFFE91E63),
    'Education': Color(0xFF673AB7),
    'Entertainment': Color(0xFFFF9800),
    'Shopping': Color(0xFFF44336),
    'Personal Care': Color(0xFF9E9E9E),
    'Insurance': Color(0xFF03A9F4),
    'Savings': Color(0xFF4CAF50),
    'Debt Payment': Color(0xFFFF5252),
    'Charity': Color(0xFF7C4DFF),
    'Family': Color(0xFF00BFA5),
    'Pets': Color(0xFFFFB74D),
    'Travel': Color(0xFF1E88E5),
    'Technology': Color(0xFF546E7A),
    'Sports': Color(0xFF43A047),
    'Miscellaneous': Color(0xFF757575),
  };

  /// Get category icon widget with color
  static Widget getCategoryIcon(String category, {double? size, Color? color}) {
    return Icon(
      getIconData(category),
      size: size,
      color: color ?? getCategoryColor(category),
    );
  }

  /// Get category chip
  static Widget getCategoryChip(String category, {VoidCallback? onTap}) {
    return ActionChip(
      avatar: getCategoryIcon(category, size: 18),
      label: Text(category),
      onPressed: onTap,
      backgroundColor: getCategoryColor(category).withOpacity(0.1),
      labelStyle: TextStyle(color: getCategoryColor(category)),
    );
  }

  /// Check if category is income category
  static bool isIncomeCategory(String category) {
    return _incomeCategories.contains(category);
  }

  /// Get default category for transaction type
  static String getDefaultCategory(bool isIncome) {
    return isIncome ? 'Other Income' : 'Miscellaneous';
  }

  /// Suggest categories based on description
  static List<String> suggestCategories(String description, {bool isIncome = false}) {
    final searchTerm = description.toLowerCase();
    final categories = isIncome ? getIncomeCategories() : getExpenseCategories();
    
    return categories.where((category) {
      final keywords = _categoryKeywords[category];
      if (keywords == null) return false;
      
      return keywords.any((keyword) => searchTerm.contains(keyword));
    }).toList();
  }

  /// Keywords for category suggestions
  static const Map<String, List<String>> _categoryKeywords = {
    'Food & Dining': ['food', 'restaurant', 'meal', 'lunch', 'dinner', 'breakfast'],
    'Groceries': ['grocery', 'supermarket', 'food', 'market'],
    'Transportation': ['fuel', 'gas', 'transport', 'bus', 'taxi', 'fare'],
    'Utilities': ['electricity', 'water', 'gas', 'internet', 'phone', 'bill'],
    // Add more keywords for other categories
  };
}