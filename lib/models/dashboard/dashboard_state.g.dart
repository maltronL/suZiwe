// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DashboardStateImpl _$$DashboardStateImplFromJson(Map<String, dynamic> json) =>
    _$DashboardStateImpl(
      totalBalance: (json['totalBalance'] as num?)?.toDouble() ?? 0.0,
      monthlyBudget: (json['monthlyBudget'] as num?)?.toDouble() ?? 0.0,
      monthlySpent: (json['monthlySpent'] as num?)?.toDouble() ?? 0.0,
      recentExpenses: (json['recentExpenses'] as List<dynamic>?)
              ?.map((e) => RecentExpense.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      upcomingPayments: (json['upcomingPayments'] as List<dynamic>?)
              ?.map((e) => Transaction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      shoppingList: (json['shoppingList'] as List<dynamic>?)
              ?.map((e) => ShoppingItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      categorySpending:
          (json['categorySpending'] as Map<String, dynamic>?)?.map(
                (k, e) => MapEntry(k, (e as num).toDouble()),
              ) ??
              const {},
      currencyRates: (json['currencyRates'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ) ??
          const {},
      isLoading: json['isLoading'] as bool? ?? false,
      error: json['error'] as String?,
    );

Map<String, dynamic> _$$DashboardStateImplToJson(
        _$DashboardStateImpl instance) =>
    <String, dynamic>{
      'totalBalance': instance.totalBalance,
      'monthlyBudget': instance.monthlyBudget,
      'monthlySpent': instance.monthlySpent,
      'recentExpenses': instance.recentExpenses.map((e) => e.toJson()).toList(),
      'upcomingPayments':
          instance.upcomingPayments.map((e) => e.toJson()).toList(),
      'shoppingList': instance.shoppingList.map((e) => e.toJson()).toList(),
      'categorySpending': instance.categorySpending,
      'currencyRates': instance.currencyRates,
      'isLoading': instance.isLoading,
      'error': instance.error,
    };
