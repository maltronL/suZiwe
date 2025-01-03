// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recent_expense.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RecentExpense _$RecentExpenseFromJson(Map<String, dynamic> json) {
  return _RecentExpense.fromJson(json);
}

/// @nodoc
mixin _$RecentExpense {
  String get id => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  /// Serializes this RecentExpense to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecentExpense
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecentExpenseCopyWith<RecentExpense> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecentExpenseCopyWith<$Res> {
  factory $RecentExpenseCopyWith(
          RecentExpense value, $Res Function(RecentExpense) then) =
      _$RecentExpenseCopyWithImpl<$Res, RecentExpense>;
  @useResult
  $Res call(
      {String id,
      String category,
      double amount,
      DateTime date,
      String currency,
      String? description});
}

/// @nodoc
class _$RecentExpenseCopyWithImpl<$Res, $Val extends RecentExpense>
    implements $RecentExpenseCopyWith<$Res> {
  _$RecentExpenseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecentExpense
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? amount = null,
    Object? date = null,
    Object? currency = null,
    Object? description = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecentExpenseImplCopyWith<$Res>
    implements $RecentExpenseCopyWith<$Res> {
  factory _$$RecentExpenseImplCopyWith(
          _$RecentExpenseImpl value, $Res Function(_$RecentExpenseImpl) then) =
      __$$RecentExpenseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String category,
      double amount,
      DateTime date,
      String currency,
      String? description});
}

/// @nodoc
class __$$RecentExpenseImplCopyWithImpl<$Res>
    extends _$RecentExpenseCopyWithImpl<$Res, _$RecentExpenseImpl>
    implements _$$RecentExpenseImplCopyWith<$Res> {
  __$$RecentExpenseImplCopyWithImpl(
      _$RecentExpenseImpl _value, $Res Function(_$RecentExpenseImpl) _then)
      : super(_value, _then);

  /// Create a copy of RecentExpense
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? category = null,
    Object? amount = null,
    Object? date = null,
    Object? currency = null,
    Object? description = freezed,
  }) {
    return _then(_$RecentExpenseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecentExpenseImpl implements _RecentExpense {
  const _$RecentExpenseImpl(
      {required this.id,
      required this.category,
      required this.amount,
      required this.date,
      this.currency = 'ZWL',
      this.description});

  factory _$RecentExpenseImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecentExpenseImplFromJson(json);

  @override
  final String id;
  @override
  final String category;
  @override
  final double amount;
  @override
  final DateTime date;
  @override
  @JsonKey()
  final String currency;
  @override
  final String? description;

  @override
  String toString() {
    return 'RecentExpense(id: $id, category: $category, amount: $amount, date: $date, currency: $currency, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecentExpenseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, category, amount, date, currency, description);

  /// Create a copy of RecentExpense
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecentExpenseImplCopyWith<_$RecentExpenseImpl> get copyWith =>
      __$$RecentExpenseImplCopyWithImpl<_$RecentExpenseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecentExpenseImplToJson(
      this,
    );
  }
}

abstract class _RecentExpense implements RecentExpense {
  const factory _RecentExpense(
      {required final String id,
      required final String category,
      required final double amount,
      required final DateTime date,
      final String currency,
      final String? description}) = _$RecentExpenseImpl;

  factory _RecentExpense.fromJson(Map<String, dynamic> json) =
      _$RecentExpenseImpl.fromJson;

  @override
  String get id;
  @override
  String get category;
  @override
  double get amount;
  @override
  DateTime get date;
  @override
  String get currency;
  @override
  String? get description;

  /// Create a copy of RecentExpense
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecentExpenseImplCopyWith<_$RecentExpenseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
