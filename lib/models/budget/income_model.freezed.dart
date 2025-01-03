// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'income_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Income _$IncomeFromJson(Map<String, dynamic> json) {
  return _Income.fromJson(json);
}

/// @nodoc
mixin _$Income {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  double? get exchangeRate => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get budgetId => throw _privateConstructorUsedError;
  bool get isRecurring => throw _privateConstructorUsedError;
  String? get recurringPeriod => throw _privateConstructorUsedError;
  DateTime? get nextRecurrence => throw _privateConstructorUsedError;
  Map<String, dynamic> get metadata => throw _privateConstructorUsedError;

  /// Serializes this Income to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Income
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IncomeCopyWith<Income> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IncomeCopyWith<$Res> {
  factory $IncomeCopyWith(Income value, $Res Function(Income) then) =
      _$IncomeCopyWithImpl<$Res, Income>;
  @useResult
  $Res call(
      {String id,
      String userId,
      double amount,
      String source,
      DateTime date,
      String currency,
      double? exchangeRate,
      String? description,
      String? budgetId,
      bool isRecurring,
      String? recurringPeriod,
      DateTime? nextRecurrence,
      Map<String, dynamic> metadata});
}

/// @nodoc
class _$IncomeCopyWithImpl<$Res, $Val extends Income>
    implements $IncomeCopyWith<$Res> {
  _$IncomeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Income
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? amount = null,
    Object? source = null,
    Object? date = null,
    Object? currency = null,
    Object? exchangeRate = freezed,
    Object? description = freezed,
    Object? budgetId = freezed,
    Object? isRecurring = null,
    Object? recurringPeriod = freezed,
    Object? nextRecurrence = freezed,
    Object? metadata = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      exchangeRate: freezed == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as double?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      budgetId: freezed == budgetId
          ? _value.budgetId
          : budgetId // ignore: cast_nullable_to_non_nullable
              as String?,
      isRecurring: null == isRecurring
          ? _value.isRecurring
          : isRecurring // ignore: cast_nullable_to_non_nullable
              as bool,
      recurringPeriod: freezed == recurringPeriod
          ? _value.recurringPeriod
          : recurringPeriod // ignore: cast_nullable_to_non_nullable
              as String?,
      nextRecurrence: freezed == nextRecurrence
          ? _value.nextRecurrence
          : nextRecurrence // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IncomeImplCopyWith<$Res> implements $IncomeCopyWith<$Res> {
  factory _$$IncomeImplCopyWith(
          _$IncomeImpl value, $Res Function(_$IncomeImpl) then) =
      __$$IncomeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      double amount,
      String source,
      DateTime date,
      String currency,
      double? exchangeRate,
      String? description,
      String? budgetId,
      bool isRecurring,
      String? recurringPeriod,
      DateTime? nextRecurrence,
      Map<String, dynamic> metadata});
}

/// @nodoc
class __$$IncomeImplCopyWithImpl<$Res>
    extends _$IncomeCopyWithImpl<$Res, _$IncomeImpl>
    implements _$$IncomeImplCopyWith<$Res> {
  __$$IncomeImplCopyWithImpl(
      _$IncomeImpl _value, $Res Function(_$IncomeImpl) _then)
      : super(_value, _then);

  /// Create a copy of Income
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? amount = null,
    Object? source = null,
    Object? date = null,
    Object? currency = null,
    Object? exchangeRate = freezed,
    Object? description = freezed,
    Object? budgetId = freezed,
    Object? isRecurring = null,
    Object? recurringPeriod = freezed,
    Object? nextRecurrence = freezed,
    Object? metadata = null,
  }) {
    return _then(_$IncomeImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      exchangeRate: freezed == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as double?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      budgetId: freezed == budgetId
          ? _value.budgetId
          : budgetId // ignore: cast_nullable_to_non_nullable
              as String?,
      isRecurring: null == isRecurring
          ? _value.isRecurring
          : isRecurring // ignore: cast_nullable_to_non_nullable
              as bool,
      recurringPeriod: freezed == recurringPeriod
          ? _value.recurringPeriod
          : recurringPeriod // ignore: cast_nullable_to_non_nullable
              as String?,
      nextRecurrence: freezed == nextRecurrence
          ? _value.nextRecurrence
          : nextRecurrence // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      metadata: null == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IncomeImpl implements _Income {
  const _$IncomeImpl(
      {required this.id,
      required this.userId,
      required this.amount,
      required this.source,
      required this.date,
      this.currency = 'ZWL',
      this.exchangeRate,
      this.description,
      this.budgetId,
      this.isRecurring = false,
      this.recurringPeriod,
      this.nextRecurrence,
      final Map<String, dynamic> metadata = const {}})
      : _metadata = metadata;

  factory _$IncomeImpl.fromJson(Map<String, dynamic> json) =>
      _$$IncomeImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final double amount;
  @override
  final String source;
  @override
  final DateTime date;
  @override
  @JsonKey()
  final String currency;
  @override
  final double? exchangeRate;
  @override
  final String? description;
  @override
  final String? budgetId;
  @override
  @JsonKey()
  final bool isRecurring;
  @override
  final String? recurringPeriod;
  @override
  final DateTime? nextRecurrence;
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
    return 'Income(id: $id, userId: $userId, amount: $amount, source: $source, date: $date, currency: $currency, exchangeRate: $exchangeRate, description: $description, budgetId: $budgetId, isRecurring: $isRecurring, recurringPeriod: $recurringPeriod, nextRecurrence: $nextRecurrence, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IncomeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.budgetId, budgetId) ||
                other.budgetId == budgetId) &&
            (identical(other.isRecurring, isRecurring) ||
                other.isRecurring == isRecurring) &&
            (identical(other.recurringPeriod, recurringPeriod) ||
                other.recurringPeriod == recurringPeriod) &&
            (identical(other.nextRecurrence, nextRecurrence) ||
                other.nextRecurrence == nextRecurrence) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      amount,
      source,
      date,
      currency,
      exchangeRate,
      description,
      budgetId,
      isRecurring,
      recurringPeriod,
      nextRecurrence,
      const DeepCollectionEquality().hash(_metadata));

  /// Create a copy of Income
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IncomeImplCopyWith<_$IncomeImpl> get copyWith =>
      __$$IncomeImplCopyWithImpl<_$IncomeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IncomeImplToJson(
      this,
    );
  }
}

abstract class _Income implements Income {
  const factory _Income(
      {required final String id,
      required final String userId,
      required final double amount,
      required final String source,
      required final DateTime date,
      final String currency,
      final double? exchangeRate,
      final String? description,
      final String? budgetId,
      final bool isRecurring,
      final String? recurringPeriod,
      final DateTime? nextRecurrence,
      final Map<String, dynamic> metadata}) = _$IncomeImpl;

  factory _Income.fromJson(Map<String, dynamic> json) = _$IncomeImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  double get amount;
  @override
  String get source;
  @override
  DateTime get date;
  @override
  String get currency;
  @override
  double? get exchangeRate;
  @override
  String? get description;
  @override
  String? get budgetId;
  @override
  bool get isRecurring;
  @override
  String? get recurringPeriod;
  @override
  DateTime? get nextRecurrence;
  @override
  Map<String, dynamic> get metadata;

  /// Create a copy of Income
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IncomeImplCopyWith<_$IncomeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
