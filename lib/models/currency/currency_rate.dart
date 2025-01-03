import 'package:freezed_annotation/freezed_annotation.dart';

part 'currency_rate.freezed.dart';
part 'currency_rate.g.dart';

@freezed
class CurrencyRate with _$CurrencyRate {
  const factory CurrencyRate({
    required String id,
    required String fromCurrency,
    required String toCurrency,
    required double officialRate,
    required double blackMarketRate,
    required DateTime timestamp,
    required String location,
    String? source,
    String? submittedBy,
    @Default(false) bool isVerified,
    @Default({}) Map<String, dynamic> metadata,
  }) = _CurrencyRate;

  factory CurrencyRate.fromJson(Map<String, dynamic> json) =>
      _$CurrencyRateFromJson(json);
}