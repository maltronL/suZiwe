// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'currency_rate.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CurrencyRate _$CurrencyRateFromJson(Map<String, dynamic> json) {
  return _CurrencyRate.fromJson(json);
}

/// @nodoc
mixin _$CurrencyRate {
  String get id => throw _privateConstructorUsedError;
  String get fromCurrency => throw _privateConstructorUsedError;
  String get toCurrency => throw _privateConstructorUsedError;
  double get officialRate => throw _privateConstructorUsedError;
  double get blackMarketRate => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  String? get source => throw _privateConstructorUsedError;
  String? get submittedBy => throw _privateConstructorUsedError;
  bool get isVerified => throw _privateConstructorUsedError;
  Map<String, dynamic> get metadata => throw _privateConstructorUsedError;

  /// Serializes this CurrencyRate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CurrencyRate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CurrencyRateCopyWith<CurrencyRate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrencyRateCopyWith<$Res> {
  factory $CurrencyRateCopyWith(
          CurrencyRate value, $Res Function(CurrencyRate) then) =
      _$CurrencyRateCopyWithImpl<$Res, CurrencyRate>;
  @useResult
  $Res call(
      {String id,
      String fromCurrency,
      String toCurrency,
      double officialRate,
      double blackMarketRate,
      DateTime timestamp,
      String location,
      String? source,
      String? submittedBy,
      bool isVerified,
      Map<String, dynamic> metadata});
}

/// @nodoc
class _$CurrencyRateCopyWithImpl<$Res, $Val extends CurrencyRate>
    implements $CurrencyRateCopyWith<$Res> {
  _$CurrencyRateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CurrencyRate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? officialRate = null,
    Object? blackMarketRate = null,
    Object? timestamp = null,
    Object? location = null,
    Object? source = freezed,
    Object? submittedBy = freezed,
    Object? isVerified = null,
    Object? metadata = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      fromCurrency: null == fromCurrency
          ? _value.fromCurrency
          : fromCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      toCurrency: null == toCurrency
          ? _value.toCurrency
          : toCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      officialRate: null == officialRate
          ? _value.officialRate
          : officialRate // ignore: cast_nullable_to_non_nullable
              as double,
      blackMarketRate: null == blackMarketRate
          ? _value.blackMarketRate
          : blackMarketRate // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      source: freezed == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String?,
      submittedBy: freezed == submittedBy
          ? _value.submittedBy
          : submittedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CurrencyRateImplCopyWith<$Res>
    implements $CurrencyRateCopyWith<$Res> {
  factory _$$CurrencyRateImplCopyWith(
          _$CurrencyRateImpl value, $Res Function(_$CurrencyRateImpl) then) =
      __$$CurrencyRateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String fromCurrency,
      String toCurrency,
      double officialRate,
      double blackMarketRate,
      DateTime timestamp,
      String location,
      String? source,
      String? submittedBy,
      bool isVerified,
      Map<String, dynamic> metadata});
}

/// @nodoc
class __$$CurrencyRateImplCopyWithImpl<$Res>
    extends _$CurrencyRateCopyWithImpl<$Res, _$CurrencyRateImpl>
    implements _$$CurrencyRateImplCopyWith<$Res> {
  __$$CurrencyRateImplCopyWithImpl(
      _$CurrencyRateImpl _value, $Res Function(_$CurrencyRateImpl) _then)
      : super(_value, _then);

  /// Create a copy of CurrencyRate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fromCurrency = null,
    Object? toCurrency = null,
    Object? officialRate = null,
    Object? blackMarketRate = null,
    Object? timestamp = null,
    Object? location = null,
    Object? source = freezed,
    Object? submittedBy = freezed,
    Object? isVerified = null,
    Object? metadata = null,
  }) {
    return _then(_$CurrencyRateImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      fromCurrency: null == fromCurrency
          ? _value.fromCurrency
          : fromCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      toCurrency: null == toCurrency
          ? _value.toCurrency
          : toCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      officialRate: null == officialRate
          ? _value.officialRate
          : officialRate // ignore: cast_nullable_to_non_nullable
              as double,
      blackMarketRate: null == blackMarketRate
          ? _value.blackMarketRate
          : blackMarketRate // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      source: freezed == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String?,
      submittedBy: freezed == submittedBy
          ? _value.submittedBy
          : submittedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      isVerified: null == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      metadata: null == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CurrencyRateImpl implements _CurrencyRate {
  const _$CurrencyRateImpl(
      {required this.id,
      required this.fromCurrency,
      required this.toCurrency,
      required this.officialRate,
      required this.blackMarketRate,
      required this.timestamp,
      required this.location,
      this.source,
      this.submittedBy,
      this.isVerified = false,
      final Map<String, dynamic> metadata = const {}})
      : _metadata = metadata;

  factory _$CurrencyRateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrencyRateImplFromJson(json);

  @override
  final String id;
  @override
  final String fromCurrency;
  @override
  final String toCurrency;
  @override
  final double officialRate;
  @override
  final double blackMarketRate;
  @override
  final DateTime timestamp;
  @override
  final String location;
  @override
  final String? source;
  @override
  final String? submittedBy;
  @override
  @JsonKey()
  final bool isVerified;
  final Map<String, dynamic> _metadata;
  @override
  @JsonKey()
  Map<String, dynamic> get metadata {
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_metadata);
  }

  @override
  String toString() {
    return 'CurrencyRate(id: $id, fromCurrency: $fromCurrency, toCurrency: $toCurrency, officialRate: $officialRate, blackMarketRate: $blackMarketRate, timestamp: $timestamp, location: $location, source: $source, submittedBy: $submittedBy, isVerified: $isVerified, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrencyRateImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fromCurrency, fromCurrency) ||
                other.fromCurrency == fromCurrency) &&
            (identical(other.toCurrency, toCurrency) ||
                other.toCurrency == toCurrency) &&
            (identical(other.officialRate, officialRate) ||
                other.officialRate == officialRate) &&
            (identical(other.blackMarketRate, blackMarketRate) ||
                other.blackMarketRate == blackMarketRate) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.submittedBy, submittedBy) ||
                other.submittedBy == submittedBy) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      fromCurrency,
      toCurrency,
      officialRate,
      blackMarketRate,
      timestamp,
      location,
      source,
      submittedBy,
      isVerified,
      const DeepCollectionEquality().hash(_metadata));

  /// Create a copy of CurrencyRate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrencyRateImplCopyWith<_$CurrencyRateImpl> get copyWith =>
      __$$CurrencyRateImplCopyWithImpl<_$CurrencyRateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrencyRateImplToJson(
      this,
    );
  }
}

abstract class _CurrencyRate implements CurrencyRate {
  const factory _CurrencyRate(
      {required final String id,
      required final String fromCurrency,
      required final String toCurrency,
      required final double officialRate,
      required final double blackMarketRate,
      required final DateTime timestamp,
      required final String location,
      final String? source,
      final String? submittedBy,
      final bool isVerified,
      final Map<String, dynamic> metadata}) = _$CurrencyRateImpl;

  factory _CurrencyRate.fromJson(Map<String, dynamic> json) =
      _$CurrencyRateImpl.fromJson;

  @override
  String get id;
  @override
  String get fromCurrency;
  @override
  String get toCurrency;
  @override
  double get officialRate;
  @override
  double get blackMarketRate;
  @override
  DateTime get timestamp;
  @override
  String get location;
  @override
  String? get source;
  @override
  String? get submittedBy;
  @override
  bool get isVerified;
  @override
  Map<String, dynamic> get metadata;

  /// Create a copy of CurrencyRate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CurrencyRateImplCopyWith<_$CurrencyRateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
