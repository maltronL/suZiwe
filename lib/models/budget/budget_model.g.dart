// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BudgetImpl _$$BudgetImplFromJson(Map<String, dynamic> json) => _$BudgetImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      name: json['name'] as String,
      currency: json['currency'] as String,
      monthlyLimit: (json['monthlyLimit'] as num).toDouble(),
      categoryLimits: (json['categoryLimits'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      transactions: (json['transactions'] as List<dynamic>?)
              ?.map((e) => Transaction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      incomes: (json['incomes'] as List<dynamic>?)
              ?.map((e) => Income.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      isArchived: json['isArchived'] as bool? ?? false,
    );

Map<String, dynamic> _$$BudgetImplToJson(_$BudgetImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'name': instance.name,
      'currency': instance.currency,
      'monthlyLimit': instance.monthlyLimit,
      'categoryLimits': instance.categoryLimits,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'transactions': instance.transactions.map((e) => e.toJson()).toList(),
      'incomes': instance.incomes.map((e) => e.toJson()).toList(),
      'isArchived': instance.isArchived,
    };
