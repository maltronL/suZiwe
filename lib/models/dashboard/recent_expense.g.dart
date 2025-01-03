// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_expense.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecentExpenseImpl _$$RecentExpenseImplFromJson(Map<String, dynamic> json) =>
    _$RecentExpenseImpl(
      id: json['id'] as String,
      category: json['category'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      currency: json['currency'] as String? ?? 'ZWL',
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$RecentExpenseImplToJson(_$RecentExpenseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'amount': instance.amount,
      'date': instance.date.toIso8601String(),
      'currency': instance.currency,
      'description': instance.description,
    };
