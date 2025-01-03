// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DashboardState _$DashboardStateFromJson(Map<String, dynamic> json) {
  return _DashboardState.fromJson(json);
}

/// @nodoc
mixin _$DashboardState {
  double get totalBalance => throw _privateConstructorUsedError;
  double get monthlyBudget => throw _privateConstructorUsedError;
  double get monthlySpent => throw _privateConstructorUsedError;
  List<RecentExpense> get recentExpenses => throw _privateConstructorUsedError;
  List<Transaction> get upcomingPayments => throw _privateConstructorUsedError;
  List<ShoppingItem> get shoppingList => throw _privateConstructorUsedError;
  Map<String, double> get categorySpending =>
      throw _privateConstructorUsedError;
  Map<String, double> get currencyRates => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Serializes this DashboardState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardStateCopyWith<DashboardState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardStateCopyWith<$Res> {
  factory $DashboardStateCopyWith(
          DashboardState value, $Res Function(DashboardState) then) =
      _$DashboardStateCopyWithImpl<$Res, DashboardState>;
  @useResult
  $Res call(
      {double totalBalance,
      double monthlyBudget,
      double monthlySpent,
      List<RecentExpense> recentExpenses,
      List<Transaction> upcomingPayments,
      List<ShoppingItem> shoppingList,
      Map<String, double> categorySpending,
      Map<String, double> currencyRates,
      bool isLoading,
      String? error});
}

/// @nodoc
class _$DashboardStateCopyWithImpl<$Res, $Val extends DashboardState>
    implements $DashboardStateCopyWith<$Res> {
  _$DashboardStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalBalance = null,
    Object? monthlyBudget = null,
    Object? monthlySpent = null,
    Object? recentExpenses = null,
    Object? upcomingPayments = null,
    Object? shoppingList = null,
    Object? categorySpending = null,
    Object? currencyRates = null,
    Object? isLoading = null,
    Object? error = freezed,
  }) {
    return _then(_value.copyWith(
      totalBalance: null == totalBalance
          ? _value.totalBalance
          : totalBalance // ignore: cast_nullable_to_non_nullable
              as double,
      monthlyBudget: null == monthlyBudget
          ? _value.monthlyBudget
          : monthlyBudget // ignore: cast_nullable_to_non_nullable
              as double,
      monthlySpent: null == monthlySpent
          ? _value.monthlySpent
          : monthlySpent // ignore: cast_nullable_to_non_nullable
              as double,
      recentExpenses: null == recentExpenses
          ? _value.recentExpenses
          : recentExpenses // ignore: cast_nullable_to_non_nullable
              as List<RecentExpense>,
      upcomingPayments: null == upcomingPayments
          ? _value.upcomingPayments
          : upcomingPayments // ignore: cast_nullable_to_non_nullable
              as List<Transaction>,
      shoppingList: null == shoppingList
          ? _value.shoppingList
          : shoppingList // ignore: cast_nullable_to_non_nullable
              as List<ShoppingItem>,
      categorySpending: null == categorySpending
          ? _value.categorySpending
          : categorySpending // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      currencyRates: null == currencyRates
          ? _value.currencyRates
          : currencyRates // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DashboardStateImplCopyWith<$Res>
    implements $DashboardStateCopyWith<$Res> {
  factory _$$DashboardStateImplCopyWith(_$DashboardStateImpl value,
          $Res Function(_$DashboardStateImpl) then) =
      __$$DashboardStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double totalBalance,
      double monthlyBudget,
      double monthlySpent,
      List<RecentExpense> recentExpenses,
      List<Transaction> upcomingPayments,
      List<ShoppingItem> shoppingList,
      Map<String, double> categorySpending,
      Map<String, double> currencyRates,
      bool isLoading,
      String? error});
}

/// @nodoc
class __$$DashboardStateImplCopyWithImpl<$Res>
    extends _$DashboardStateCopyWithImpl<$Res, _$DashboardStateImpl>
    implements _$$DashboardStateImplCopyWith<$Res> {
  __$$DashboardStateImplCopyWithImpl(
      _$DashboardStateImpl _value, $Res Function(_$DashboardStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of DashboardState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalBalance = null,
    Object? monthlyBudget = null,
    Object? monthlySpent = null,
    Object? recentExpenses = null,
    Object? upcomingPayments = null,
    Object? shoppingList = null,
    Object? categorySpending = null,
    Object? currencyRates = null,
    Object? isLoading = null,
    Object? error = freezed,
  }) {
    return _then(_$DashboardStateImpl(
      totalBalance: null == totalBalance
          ? _value.totalBalance
          : totalBalance // ignore: cast_nullable_to_non_nullable
              as double,
      monthlyBudget: null == monthlyBudget
          ? _value.monthlyBudget
          : monthlyBudget // ignore: cast_nullable_to_non_nullable
              as double,
      monthlySpent: null == monthlySpent
          ? _value.monthlySpent
          : monthlySpent // ignore: cast_nullable_to_non_nullable
              as double,
      recentExpenses: null == recentExpenses
          ? _value._recentExpenses
          : recentExpenses // ignore: cast_nullable_to_non_nullable
              as List<RecentExpense>,
      upcomingPayments: null == upcomingPayments
          ? _value._upcomingPayments
          : upcomingPayments // ignore: cast_nullable_to_non_nullable
              as List<Transaction>,
      shoppingList: null == shoppingList
          ? _value._shoppingList
          : shoppingList // ignore: cast_nullable_to_non_nullable
              as List<ShoppingItem>,
      categorySpending: null == categorySpending
          ? _value._categorySpending
          : categorySpending // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      currencyRates: null == currencyRates
          ? _value._currencyRates
          : currencyRates // ignore: cast_nullable_to_non_nullable
              as Map<String, double>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardStateImpl implements _DashboardState {
  const _$DashboardStateImpl(
      {this.totalBalance = 0.0,
      this.monthlyBudget = 0.0,
      this.monthlySpent = 0.0,
      final List<RecentExpense> recentExpenses = const [],
      final List<Transaction> upcomingPayments = const [],
      final List<ShoppingItem> shoppingList = const [],
      final Map<String, double> categorySpending = const {},
      final Map<String, double> currencyRates = const {},
      this.isLoading = false,
      this.error})
      : _recentExpenses = recentExpenses,
        _upcomingPayments = upcomingPayments,
        _shoppingList = shoppingList,
        _categorySpending = categorySpending,
        _currencyRates = currencyRates;

  factory _$DashboardStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardStateImplFromJson(json);

  @override
  @JsonKey()
  final double totalBalance;
  @override
  @JsonKey()
  final double monthlyBudget;
  @override
  @JsonKey()
  final double monthlySpent;
  final List<RecentExpense> _recentExpenses;
  @override
  @JsonKey()
  List<RecentExpense> get recentExpenses {
    if (_recentExpenses is EqualUnmodifiableListView) return _recentExpenses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentExpenses);
  }

  final List<Transaction> _upcomingPayments;
  @override
  @JsonKey()
  List<Transaction> get upcomingPayments {
    if (_upcomingPayments is EqualUnmodifiableListView)
      return _upcomingPayments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_upcomingPayments);
  }

  final List<ShoppingItem> _shoppingList;
  @override
  @JsonKey()
  List<ShoppingItem> get shoppingList {
    if (_shoppingList is EqualUnmodifiableListView) return _shoppingList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_shoppingList);
  }

  final Map<String, double> _categorySpending;
  @override
  @JsonKey()
  Map<String, double> get categorySpending {
    if (_categorySpending is EqualUnmodifiableMapView) return _categorySpending;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_categorySpending);
  }

  final Map<String, double> _currencyRates;
  @override
  @JsonKey()
  Map<String, double> get currencyRates {
    if (_currencyRates is EqualUnmodifiableMapView) return _currencyRates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_currencyRates);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? error;

  @override
  String toString() {
    return 'DashboardState(totalBalance: $totalBalance, monthlyBudget: $monthlyBudget, monthlySpent: $monthlySpent, recentExpenses: $recentExpenses, upcomingPayments: $upcomingPayments, shoppingList: $shoppingList, categorySpending: $categorySpending, currencyRates: $currencyRates, isLoading: $isLoading, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardStateImpl &&
            (identical(other.totalBalance, totalBalance) ||
                other.totalBalance == totalBalance) &&
            (identical(other.monthlyBudget, monthlyBudget) ||
                other.monthlyBudget == monthlyBudget) &&
            (identical(other.monthlySpent, monthlySpent) ||
                other.monthlySpent == monthlySpent) &&
            const DeepCollectionEquality()
                .equals(other._recentExpenses, _recentExpenses) &&
            const DeepCollectionEquality()
                .equals(other._upcomingPayments, _upcomingPayments) &&
            const DeepCollectionEquality()
                .equals(other._shoppingList, _shoppingList) &&
            const DeepCollectionEquality()
                .equals(other._categorySpending, _categorySpending) &&
            const DeepCollectionEquality()
                .equals(other._currencyRates, _currencyRates) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalBalance,
      monthlyBudget,
      monthlySpent,
      const DeepCollectionEquality().hash(_recentExpenses),
      const DeepCollectionEquality().hash(_upcomingPayments),
      const DeepCollectionEquality().hash(_shoppingList),
      const DeepCollectionEquality().hash(_categorySpending),
      const DeepCollectionEquality().hash(_currencyRates),
      isLoading,
      error);

  /// Create a copy of DashboardState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardStateImplCopyWith<_$DashboardStateImpl> get copyWith =>
      __$$DashboardStateImplCopyWithImpl<_$DashboardStateImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardStateImplToJson(
      this,
    );
  }
}

abstract class _DashboardState implements DashboardState {
  const factory _DashboardState(
      {final double totalBalance,
      final double monthlyBudget,
      final double monthlySpent,
      final List<RecentExpense> recentExpenses,
      final List<Transaction> upcomingPayments,
      final List<ShoppingItem> shoppingList,
      final Map<String, double> categorySpending,
      final Map<String, double> currencyRates,
      final bool isLoading,
      final String? error}) = _$DashboardStateImpl;

  factory _DashboardState.fromJson(Map<String, dynamic> json) =
      _$DashboardStateImpl.fromJson;

  @override
  double get totalBalance;
  @override
  double get monthlyBudget;
  @override
  double get monthlySpent;
  @override
  List<RecentExpense> get recentExpenses;
  @override
  List<Transaction> get upcomingPayments;
  @override
  List<ShoppingItem> get shoppingList;
  @override
  Map<String, double> get categorySpending;
  @override
  Map<String, double> get currencyRates;
  @override
  bool get isLoading;
  @override
  String? get error;

  /// Create a copy of DashboardState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardStateImplCopyWith<_$DashboardStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
