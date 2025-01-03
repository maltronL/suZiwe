// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StoreItem _$StoreItemFromJson(Map<String, dynamic> json) {
  return _StoreItem.fromJson(json);
}

/// @nodoc
mixin _$StoreItem {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get store => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  DateTime get lastUpdated => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  List<PriceHistory> get priceHistory => throw _privateConstructorUsedError;
  Map<String, dynamic> get metadata => throw _privateConstructorUsedError;

  /// Serializes this StoreItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoreItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoreItemCopyWith<StoreItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoreItemCopyWith<$Res> {
  factory $StoreItemCopyWith(StoreItem value, $Res Function(StoreItem) then) =
      _$StoreItemCopyWithImpl<$Res, StoreItem>;
  @useResult
  $Res call(
      {String id,
      String name,
      String store,
      double price,
      String location,
      DateTime lastUpdated,
      String currency,
      String? category,
      String? description,
      List<PriceHistory> priceHistory,
      Map<String, dynamic> metadata});
}

/// @nodoc
class _$StoreItemCopyWithImpl<$Res, $Val extends StoreItem>
    implements $StoreItemCopyWith<$Res> {
  _$StoreItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoreItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? store = null,
    Object? price = null,
    Object? location = null,
    Object? lastUpdated = null,
    Object? currency = null,
    Object? category = freezed,
    Object? description = freezed,
    Object? priceHistory = null,
    Object? metadata = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      store: null == store
          ? _value.store
          : store // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      lastUpdated: null == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      priceHistory: null == priceHistory
          ? _value.priceHistory
          : priceHistory // ignore: cast_nullable_to_non_nullable
              as List<PriceHistory>,
      metadata: null == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StoreItemImplCopyWith<$Res>
    implements $StoreItemCopyWith<$Res> {
  factory _$$StoreItemImplCopyWith(
          _$StoreItemImpl value, $Res Function(_$StoreItemImpl) then) =
      __$$StoreItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String store,
      double price,
      String location,
      DateTime lastUpdated,
      String currency,
      String? category,
      String? description,
      List<PriceHistory> priceHistory,
      Map<String, dynamic> metadata});
}

/// @nodoc
class __$$StoreItemImplCopyWithImpl<$Res>
    extends _$StoreItemCopyWithImpl<$Res, _$StoreItemImpl>
    implements _$$StoreItemImplCopyWith<$Res> {
  __$$StoreItemImplCopyWithImpl(
      _$StoreItemImpl _value, $Res Function(_$StoreItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of StoreItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? store = null,
    Object? price = null,
    Object? location = null,
    Object? lastUpdated = null,
    Object? currency = null,
    Object? category = freezed,
    Object? description = freezed,
    Object? priceHistory = null,
    Object? metadata = null,
  }) {
    return _then(_$StoreItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      store: null == store
          ? _value.store
          : store // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String,
      lastUpdated: null == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      priceHistory: null == priceHistory
          ? _value._priceHistory
          : priceHistory // ignore: cast_nullable_to_non_nullable
              as List<PriceHistory>,
      metadata: null == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StoreItemImpl implements _StoreItem {
  const _$StoreItemImpl(
      {required this.id,
      required this.name,
      required this.store,
      required this.price,
      required this.location,
      required this.lastUpdated,
      this.currency = 'ZWL',
      this.category,
      this.description,
      final List<PriceHistory> priceHistory = const [],
      final Map<String, dynamic> metadata = const {}})
      : _priceHistory = priceHistory,
        _metadata = metadata;

  factory _$StoreItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoreItemImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String store;
  @override
  final double price;
  @override
  final String location;
  @override
  final DateTime lastUpdated;
  @override
  @JsonKey()
  final String currency;
  @override
  final String? category;
  @override
  final String? description;
  final List<PriceHistory> _priceHistory;
  @override
  @JsonKey()
  List<PriceHistory> get priceHistory {
    if (_priceHistory is EqualUnmodifiableListView) return _priceHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_priceHistory);
  }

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
    return 'StoreItem(id: $id, name: $name, store: $store, price: $price, location: $location, lastUpdated: $lastUpdated, currency: $currency, category: $category, description: $description, priceHistory: $priceHistory, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoreItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.store, store) || other.store == store) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality()
                .equals(other._priceHistory, _priceHistory) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      store,
      price,
      location,
      lastUpdated,
      currency,
      category,
      description,
      const DeepCollectionEquality().hash(_priceHistory),
      const DeepCollectionEquality().hash(_metadata));

  /// Create a copy of StoreItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoreItemImplCopyWith<_$StoreItemImpl> get copyWith =>
      __$$StoreItemImplCopyWithImpl<_$StoreItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StoreItemImplToJson(
      this,
    );
  }
}

abstract class _StoreItem implements StoreItem {
  const factory _StoreItem(
      {required final String id,
      required final String name,
      required final String store,
      required final double price,
      required final String location,
      required final DateTime lastUpdated,
      final String currency,
      final String? category,
      final String? description,
      final List<PriceHistory> priceHistory,
      final Map<String, dynamic> metadata}) = _$StoreItemImpl;

  factory _StoreItem.fromJson(Map<String, dynamic> json) =
      _$StoreItemImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get store;
  @override
  double get price;
  @override
  String get location;
  @override
  DateTime get lastUpdated;
  @override
  String get currency;
  @override
  String? get category;
  @override
  String? get description;
  @override
  List<PriceHistory> get priceHistory;
  @override
  Map<String, dynamic> get metadata;

  /// Create a copy of StoreItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoreItemImplCopyWith<_$StoreItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
