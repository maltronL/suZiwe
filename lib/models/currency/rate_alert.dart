import 'package:freezed_annotation/freezed_annotation.dart';

part 'rate_alert.freezed.dart';
part 'rate_alert.g.dart';

@freezed
class RateAlert with _$RateAlert {
  const factory RateAlert({
    required String id,
    required String currency,
    required String condition, // 'above' or 'below'
    required double threshold,
    required DateTime createdAt,
    String? userId,
    bool? isActive,
    DateTime? lastTriggered,
  }) = _RateAlert;

  factory RateAlert.fromJson(Map<String, dynamic> json) => 
      _$RateAlertFromJson(json);
} 