// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_rate.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CurrencyRateImpl _$$CurrencyRateImplFromJson(Map<String, dynamic> json) =>
    _$CurrencyRateImpl(
      id: json['id'] as String,
      fromCurrency: json['fromCurrency'] as String,
      toCurrency: json['toCurrency'] as String,
      officialRate: (json['officialRate'] as num).toDouble(),
      blackMarketRate: (json['blackMarketRate'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      location: json['location'] as String,
      source: json['source'] as String?,
      submittedBy: json['submittedBy'] as String?,
      isVerified: json['isVerified'] as bool? ?? false,
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$CurrencyRateImplToJson(_$CurrencyRateImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fromCurrency': instance.fromCurrency,
      'toCurrency': instance.toCurrency,
      'officialRate': instance.officialRate,
      'blackMarketRate': instance.blackMarketRate,
      'timestamp': instance.timestamp.toIso8601String(),
      'location': instance.location,
      'source': instance.source,
      'submittedBy': instance.submittedBy,
      'isVerified': instance.isVerified,
      'metadata': instance.metadata,
    };
