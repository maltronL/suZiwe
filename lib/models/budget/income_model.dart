import 'package:freezed_annotation/freezed_annotation.dart';

part 'income_model.freezed.dart';
part 'income_model.g.dart';

@freezed
class Income with _$Income {
  const factory Income({
    required String id,
    required String userId,
    required double amount,
    required String source,
    required DateTime date,
    @Default('ZWL') String currency,
    double? exchangeRate,
    String? description,
    String? budgetId,
    @Default(false) bool isRecurring,
    String? recurringPeriod,
    DateTime? nextRecurrence,
    @Default({}) Map<String, dynamic> metadata,
  }) = _Income;

  factory Income.fromJson(Map<String, dynamic> json) => _$IncomeFromJson(json);
}