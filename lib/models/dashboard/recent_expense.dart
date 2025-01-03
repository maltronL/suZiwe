import 'package:freezed_annotation/freezed_annotation.dart';

part 'recent_expense.freezed.dart';
part 'recent_expense.g.dart';

@freezed
class RecentExpense with _$RecentExpense {
  const factory RecentExpense({
    required String id,
    required String category,
    required double amount,
    required DateTime date,
    @Default('ZWL') String currency,
    String? description,
  }) = _RecentExpense;

  factory RecentExpense.fromJson(Map<String, dynamic> json) => 
      _$RecentExpenseFromJson(json);
} 