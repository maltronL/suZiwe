// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_history.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PriceHistoryImpl _$$PriceHistoryImplFromJson(Map<String, dynamic> json) =>
    _$PriceHistoryImpl(
      id: json['id'] as String,
      itemId: json['itemId'] as String,
      price: (json['price'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      currency: json['currency'] as String? ?? 'ZWL',
      exchangeRate: (json['exchangeRate'] as num?)?.toDouble(),
      location: json['location'] as String?,
      source: json['source'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$PriceHistoryImplToJson(_$PriceHistoryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemId': instance.itemId,
      'price': instance.price,
      'date': instance.date.toIso8601String(),
      'currency': instance.currency,
      'exchangeRate': instance.exchangeRate,
      'location': instance.location,
      'source': instance.source,
      'metadata': instance.metadata,
    };
