import 'package:freezed_annotation/freezed_annotation.dart';
import 'store_item.dart';

part 'shopping_list.freezed.dart';
part 'shopping_list.g.dart';

@freezed
class ShoppingList with _$ShoppingList {
  const factory ShoppingList({
    required String id,
    required String name,
    required DateTime createdAt,
    required String userId,
    @Default([]) List<ShoppingListItem> items,
    String? description,
    DateTime? completedAt,
    @Default(false) bool isArchived,
  }) = _ShoppingList;

  factory ShoppingList.fromJson(Map<String, dynamic> json) => 
      _$ShoppingListFromJson(json);
}

@freezed
class ShoppingListItem with _$ShoppingListItem {
  const factory ShoppingListItem({
    required String id,
    required String name,
    required int quantity,
    @Default(false) bool isPurchased,
    StoreItem? selectedItem,
    double? estimatedPrice,
    String? note,
  }) = _ShoppingListItem;

  factory ShoppingListItem.fromJson(Map<String, dynamic> json) => 
      _$ShoppingListItemFromJson(json);
} 