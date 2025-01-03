// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransactionImpl _$$TransactionImplFromJson(Map<String, dynamic> json) =>
    _$TransactionImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      amount: (json['amount'] as num).toDouble(),
      category: json['category'] as String,
      date: DateTime.parse(json['date'] as String),
      currency: json['currency'] as String? ?? 'ZWL',
      exchangeRate: (json['exchangeRate'] as num?)?.toDouble(),
      description: json['description'] as String?,
      location: json['location'] as String?,
      receipt: json['receipt'] as String?,
      budgetId: json['budgetId'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$TransactionImplToJson(_$TransactionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'amount': instance.amount,
      'category': instance.category,
      'date': instance.date.toIso8601String(),
      'currency': instance.currency,
      'exchangeRate': instance.exchangeRate,
      'description': instance.description,
      'location': instance.location,
      'receipt': instance.receipt,
      'budgetId': instance.budgetId,
      'metadata': instance.metadata,
    };
