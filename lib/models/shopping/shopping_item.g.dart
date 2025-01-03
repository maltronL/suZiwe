// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ShoppingItemImpl _$$ShoppingItemImplFromJson(Map<String, dynamic> json) =>
    _$ShoppingItemImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      estimatedPrice: (json['estimatedPrice'] as num).toDouble(),
      currency: json['currency'] as String? ?? 'ZWL',
      priority: $enumDecodeNullable(_$PriorityEnumMap, json['priority']) ??
          Priority.medium,
      isPurchased: json['isPurchased'] as bool? ?? false,
      category: json['category'] as String?,
      description: json['description'] as String?,
      purchaseDate: json['purchaseDate'] == null
          ? null
          : DateTime.parse(json['purchaseDate'] as String),
      actualPrice: (json['actualPrice'] as num?)?.toDouble(),
      budgetId: json['budgetId'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$ShoppingItemImplToJson(_$ShoppingItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'estimatedPrice': instance.estimatedPrice,
      'currency': instance.currency,
      'priority': _$PriorityEnumMap[instance.priority]!,
      'isPurchased': instance.isPurchased,
      'category': instance.category,
      'description': instance.description,
      'purchaseDate': instance.purchaseDate?.toIso8601String(),
      'actualPrice': instance.actualPrice,
      'budgetId': instance.budgetId,
      'metadata': instance.metadata,
    };

const _$PriorityEnumMap = {
  Priority.low: 'low',
  Priority.medium: 'medium',
  Priority.high: 'high',
};
