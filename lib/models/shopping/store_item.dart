import 'package:freezed_annotation/freezed_annotation.dart';
import 'price_history.dart';

part 'store_item.freezed.dart';
part 'store_item.g.dart';

@freezed
class StoreItem with _$StoreItem {
  const factory StoreItem({
    required String id,
    required String name,
    required String store,
    required double price,
    required String location,
    required DateTime lastUpdated,
    @Default('ZWL') String currency,
    String? category,
    String? description,
    @Default([]) List<PriceHistory> priceHistory,
    @Default({}) Map<String, dynamic> metadata,
  }) = _StoreItem;

  factory StoreItem.fromJson(Map<String, dynamic> json) => 
      _$StoreItemFromJson(json);
} 