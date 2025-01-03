// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StoreItemImpl _$$StoreItemImplFromJson(Map<String, dynamic> json) =>
    _$StoreItemImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      store: json['store'] as String,
      price: (json['price'] as num).toDouble(),
      location: json['location'] as String,
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
      currency: json['currency'] as String? ?? 'ZWL',
      category: json['category'] as String?,
      description: json['description'] as String?,
      priceHistory: (json['priceHistory'] as List<dynamic>?)
              ?.map((e) => PriceHistory.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$StoreItemImplToJson(_$StoreItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'store': instance.store,
      'price': instance.price,
      'location': instance.location,
      'lastUpdated': instance.lastUpdated.toIso8601String(),
      'currency': instance.currency,
      'category': instance.category,
      'description': instance.description,
      'priceHistory': instance.priceHistory.map((e) => e.toJson()).toList(),
      'metadata': instance.metadata,
    };
