import 'package:freezed_annotation/freezed_annotation.dart';

part 'shopping_item.freezed.dart';
part 'shopping_item.g.dart';

@freezed
class ShoppingItem with _$ShoppingItem {
  const factory ShoppingItem({
    required String id,
    required String name,
    required double estimatedPrice,
    @Default('ZWL') String currency,
    @Default(Priority.medium) Priority priority,
    @Default(false) bool isPurchased,
    String? category,
    String? description,
    DateTime? purchaseDate,
    double? actualPrice,
    String? budgetId,
    @Default({}) Map<String, dynamic> metadata,
  }) = _ShoppingItem;

  factory ShoppingItem.fromJson(Map<String, dynamic> json) => 
      _$ShoppingItemFromJson(json);
}

enum Priority { low, medium, high } 