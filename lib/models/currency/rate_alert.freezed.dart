// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rate_alert.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RateAlert _$RateAlertFromJson(Map<String, dynamic> json) {
  return _RateAlert.fromJson(json);
}

/// @nodoc
mixin _$RateAlert {
  String get id => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get condition =>
      throw _privateConstructorUsedError; // 'above' or 'below'
  double get threshold => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  bool? get isActive => throw _privateConstructorUsedError;
  DateTime? get lastTriggered => throw _privateConstructorUsedError;

  /// Serializes this RateAlert to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RateAlert
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RateAlertCopyWith<RateAlert> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RateAlertCopyWith<$Res> {
  factory $RateAlertCopyWith(RateAlert value, $Res Function(RateAlert) then) =
      _$RateAlertCopyWithImpl<$Res, RateAlert>;
  @useResult
  $Res call(
      {String id,
      String currency,
      String condition,
      double threshold,
      DateTime createdAt,
      String? userId,
      bool? isActive,
      DateTime? lastTriggered});
}

/// @nodoc
class _$RateAlertCopyWithImpl<$Res, $Val extends RateAlert>
    implements $RateAlertCopyWith<$Res> {
  _$RateAlertCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RateAlert
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? currency = null,
    Object? condition = null,
    Object? threshold = null,
    Object? createdAt = null,
    Object? userId = freezed,
    Object? isActive = freezed,
    Object? lastTriggered = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      condition: null == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String,
      threshold: null == threshold
          ? _value.threshold
          : threshold // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool?,
      lastTriggered: freezed == lastTriggered
          ? _value.lastTriggered
          : lastTriggered // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RateAlertImplCopyWith<$Res>
    implements $RateAlertCopyWith<$Res> {
  factory _$$RateAlertImplCopyWith(
          _$RateAlertImpl value, $Res Function(_$RateAlertImpl) then) =
      __$$RateAlertImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String currency,
      String condition,
      double threshold,
      DateTime createdAt,
      String? userId,
      bool? isActive,
      DateTime? lastTriggered});
}

/// @nodoc
class __$$RateAlertImplCopyWithImpl<$Res>
    extends _$RateAlertCopyWithImpl<$Res, _$RateAlertImpl>
    implements _$$RateAlertImplCopyWith<$Res> {
  __$$RateAlertImplCopyWithImpl(
      _$RateAlertImpl _value, $Res Function(_$RateAlertImpl) _then)
      : super(_value, _then);

  /// Create a copy of RateAlert
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? currency = null,
    Object? condition = null,
    Object? threshold = null,
    Object? createdAt = null,
    Object? userId = freezed,
    Object? isActive = freezed,
    Object? lastTriggered = freezed,
  }) {
    return _then(_$RateAlertImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      condition: null == condition
          ? _value.condition
          : condition // ignore: cast_nullable_to_non_nullable
              as String,
      threshold: null == threshold
          ? _value.threshold
          : threshold // ignore: cast_nullable_to_non_nullable
              as double,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool?,
      lastTriggered: freezed == lastTriggered
          ? _value.lastTriggered
          : lastTriggered // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RateAlertImpl implements _RateAlert {
  const _$RateAlertImpl(
      {required this.id,
      required this.currency,
      required this.condition,
      required this.threshold,
      required this.createdAt,
      this.userId,
      this.isActive,
      this.lastTriggered});

  factory _$RateAlertImpl.fromJson(Map<String, dynamic> json) =>
      _$$RateAlertImplFromJson(json);

  @override
  final String id;
  @override
  final String currency;
  @override
  final String condition;
// 'above' or 'below'
  @override
  final double threshold;
  @override
  final DateTime createdAt;
  @override
  final String? userId;
  @override
  final bool? isActive;
  @override
  final DateTime? lastTriggered;

  @override
  String toString() {
    return 'RateAlert(id: $id, currency: $currency, condition: $condition, threshold: $threshold, createdAt: $createdAt, userId: $userId, isActive: $isActive, lastTriggered: $lastTriggered)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RateAlertImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.condition, condition) ||
                other.condition == condition) &&
            (identical(other.threshold, threshold) ||
                other.threshold == threshold) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.lastTriggered, lastTriggered) ||
                other.lastTriggered == lastTriggered));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, currency, condition,
      threshold, createdAt, userId, isActive, lastTriggered);

  /// Create a copy of RateAlert
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RateAlertImplCopyWith<_$RateAlertImpl> get copyWith =>
      __$$RateAlertImplCopyWithImpl<_$RateAlertImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RateAlertImplToJson(
      this,
    );
  }
}

abstract class _RateAlert implements RateAlert {
  const factory _RateAlert(
      {required final String id,
      required final String currency,
      required final String condition,
      required final double threshold,
      required final DateTime createdAt,
      final String? userId,
      final bool? isActive,
      final DateTime? lastTriggered}) = _$RateAlertImpl;

  factory _RateAlert.fromJson(Map<String, dynamic> json) =
      _$RateAlertImpl.fromJson;

  @override
  String get id;
  @override
  String get currency;
  @override
  String get condition; // 'above' or 'below'
  @override
  double get threshold;
  @override
  DateTime get createdAt;
  @override
  String? get userId;
  @override
  bool? get isActive;
  @override
  DateTime? get lastTriggered;

  /// Create a copy of RateAlert
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RateAlertImplCopyWith<_$RateAlertImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
