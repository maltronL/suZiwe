// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rate_alert.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RateAlertImpl _$$RateAlertImplFromJson(Map<String, dynamic> json) =>
    _$RateAlertImpl(
      id: json['id'] as String,
      currency: json['currency'] as String,
      condition: json['condition'] as String,
      threshold: (json['threshold'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      userId: json['userId'] as String?,
      isActive: json['isActive'] as bool?,
      lastTriggered: json['lastTriggered'] == null
          ? null
          : DateTime.parse(json['lastTriggered'] as String),
    );

Map<String, dynamic> _$$RateAlertImplToJson(_$RateAlertImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'currency': instance.currency,
      'condition': instance.condition,
      'threshold': instance.threshold,
      'createdAt': instance.createdAt.toIso8601String(),
      'userId': instance.userId,
      'isActive': instance.isActive,
      'lastTriggered': instance.lastTriggered?.toIso8601String(),
    };
