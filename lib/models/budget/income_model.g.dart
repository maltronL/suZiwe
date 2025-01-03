// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'income_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IncomeImpl _$$IncomeImplFromJson(Map<String, dynamic> json) => _$IncomeImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      amount: (json['amount'] as num).toDouble(),
      source: json['source'] as String,
      date: DateTime.parse(json['date'] as String),
      currency: json['currency'] as String? ?? 'ZWL',
      exchangeRate: (json['exchangeRate'] as num?)?.toDouble(),
      description: json['description'] as String?,
      budgetId: json['budgetId'] as String?,
      isRecurring: json['isRecurring'] as bool? ?? false,
      recurringPeriod: json['recurringPeriod'] as String?,
      nextRecurrence: json['nextRecurrence'] == null
          ? null
          : DateTime.parse(json['nextRecurrence'] as String),
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$$IncomeImplToJson(_$IncomeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'amount': instance.amount,
      'source': instance.source,
      'date': instance.date.toIso8601String(),
      'currency': instance.currency,
      'exchangeRate': instance.exchangeRate,
      'description': instance.description,
      'budgetId': instance.budgetId,
      'isRecurring': instance.isRecurring,
      'recurringPeriod': instance.recurringPeriod,
      'nextRecurrence': instance.nextRecurrence?.toIso8601String(),
      'metadata': instance.metadata,
    };
