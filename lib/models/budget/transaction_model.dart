import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

@freezed
class Transaction with _$Transaction {
  const factory Transaction({
    required String id,
    required String userId,
    required double amount,
    required String category,
    required DateTime date,
    @Default('ZWL') String currency,
    double? exchangeRate,
    String? description,
    String? location,
    String? receipt,
    String? budgetId,
    @Default({}) Map<String, dynamic> metadata,
  }) = _Transaction;

  factory Transaction.fromJson(Map<String, dynamic> json) => 
      _$TransactionFromJson(json);
} 