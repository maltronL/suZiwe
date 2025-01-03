// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ShoppingListImpl _$$ShoppingListImplFromJson(Map<String, dynamic> json) =>
    _$ShoppingListImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      userId: json['userId'] as String,
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => ShoppingListItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      description: json['description'] as String?,
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      isArchived: json['isArchived'] as bool? ?? false,
    );

Map<String, dynamic> _$$ShoppingListImplToJson(_$ShoppingListImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'createdAt': instance.createdAt.toIso8601String(),
      'userId': instance.userId,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'description': instance.description,
      'completedAt': instance.completedAt?.toIso8601String(),
      'isArchived': instance.isArchived,
    };

_$ShoppingListItemImpl _$$ShoppingListItemImplFromJson(
        Map<String, dynamic> json) =>
    _$ShoppingListItemImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      quantity: (json['quantity'] as num).toInt(),
      isPurchased: json['isPurchased'] as bool? ?? false,
      selectedItem: json['selectedItem'] == null
          ? null
          : StoreItem.fromJson(json['selectedItem'] as Map<String, dynamic>),
      estimatedPrice: (json['estimatedPrice'] as num?)?.toDouble(),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$$ShoppingListItemImplToJson(
        _$ShoppingListItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'quantity': instance.quantity,
      'isPurchased': instance.isPurchased,
      'selectedItem': instance.selectedItem?.toJson(),
      'estimatedPrice': instance.estimatedPrice,
      'note': instance.note,
    };
