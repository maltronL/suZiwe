import 'package:freezed_annotation/freezed_annotation.dart';

part 'price_history.freezed.dart';
part 'price_history.g.dart';

@freezed
class PriceHistory with _$PriceHistory {
  const factory PriceHistory({
    required String id,
    required String itemId,
    required double price,
    required DateTime date,
    @Default('ZWL') String currency,
    double? exchangeRate,
    String? location,
    String? source,
    @Default({}) Map<String, dynamic> metadata,
  }) = _PriceHistory;

  factory PriceHistory.fromJson(Map<String, dynamic> json) => 
      _$PriceHistoryFromJson(json);
} 