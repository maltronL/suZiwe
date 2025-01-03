import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suziwe/services/shopping_service.dart';
import '../models/shopping/store_item.dart';
import '../models/shopping/shopping_list.dart';
import '../services/price_history_service.dart';
import '../models/shopping/price_history.dart';
import 'app_providers.dart';

// Service provider
final shoppingServiceProvider = Provider<ShoppingService>((ref) {
  return ShoppingService();
});

// Store Items providers
final storeItemsProvider = StreamProvider<List<StoreItem>>((ref) {
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) {
    return const Stream.empty();
  }
  
  return FirebaseFirestore.instance
      .collection('store_items')
      .where('name', isGreaterThanOrEqualTo: query)
      .where('name', isLessThanOrEqualTo: '$query\uf8ff')
      .snapshots()
      .map((snapshot) => snapshot.docs
          .map((doc) => StoreItem.fromJson(doc.data()))
          .toList());
});

final searchQueryProvider = StateProvider<String>((ref) => '');

final priceAlertsProvider = StreamProvider<List<StoreItem>>((ref) {
  final userId = ref.watch(authServiceProvider).currentUser?.uid;
  if (userId == null) return const Stream.empty();
  
  return ref.watch(shoppingServiceProvider).getPriceAlerts(userId);
});

// Shopping Lists providers
final shoppingListsProvider = StateNotifierProvider<ShoppingListsNotifier, 
    AsyncValue<List<ShoppingList>>>((ref) {
  return ShoppingListsNotifier(ref);
});

class ShoppingListsNotifier extends StateNotifier<AsyncValue<List<ShoppingList>>> {
  final Ref _ref;

  ShoppingListsNotifier(this._ref) : super(const AsyncValue.loading()) {
    loadLists();
  }

  Future<void> loadLists() async {
    try {
      final userId = _ref.read(authServiceProvider).currentUser?.uid;
      if (userId == null) {
        state = const AsyncValue.data([]);
        return;
      }

      final lists = await _ref
          .read(shoppingServiceProvider)
          .getUserLists(userId);
      state = AsyncValue.data(lists);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> createList(ShoppingList list) async {
    try {
      await _ref.read(shoppingServiceProvider).createShoppingList(list);
      await loadLists();
    } catch (e) {
      throw Exception('Failed to create list: $e');
    }
  }

  Future<void> updateList(ShoppingList list) async {
    try {
      await _ref.read(shoppingServiceProvider).updateShoppingList(list);
      await loadLists();
    } catch (e) {
      throw Exception('Failed to update list: $e');
    }
  }

  Future<void> archiveList(String listId) async {
    try {
      final userId = _ref.read(authServiceProvider).currentUser?.uid;
      if (userId == null) throw Exception('User not authenticated');

      await _ref.read(shoppingServiceProvider).archiveShoppingList(
        userId,
        listId,
      );
      await loadLists();
    } catch (e) {
      throw Exception('Failed to archive list: $e');
    }
  }
}

// Selected shopping list provider
final selectedListProvider = StateProvider<ShoppingList?>((ref) => null);

// Price history provider
final priceHistoryProvider = FutureProvider.family<List<PriceHistory>, String>(
  (ref, itemId) async {
    final items = await ref.watch(storeItemsProvider.future);
    final item = items.firstWhere((item) => item.id == itemId);
    return item.priceHistory;
  },
);

// Best price provider
final bestPriceProvider = Provider.family<StoreItem?, String>((ref, itemName) {
  final items = ref.watch(storeItemsProvider).value ?? [];
  if (items.isEmpty) return null;
  
  return items
      .where((item) => item.name == itemName)
      .reduce((curr, next) => 
          curr.price < next.price ? curr : next);
});

// Price comparison provider
final priceComparisonProvider = Provider.family<List<StoreItem>, String>(
  (ref, itemName) {
    final items = ref.watch(storeItemsProvider).value ?? [];
    return items
        .where((item) => item.name == itemName)
        .toList()
      ..sort((a, b) => a.price.compareTo(b.price));
  },
);

final priceHistoryServiceProvider = Provider<PriceHistoryService>((ref) {
  return PriceHistoryService();
});

final itemPriceHistoryProvider = StreamProvider.family<List<PriceHistory>, String>((ref, itemId) {
  return ref.watch(priceHistoryServiceProvider).watchPriceHistory(itemId);
});

final itemPriceTrendsProvider = FutureProvider.family<Map<String, double>, String>((ref, itemId) async {
  final now = DateTime.now();
  final startDate = now.subtract(const Duration(days: 30)); // Last 30 days

  return ref.read(priceHistoryServiceProvider).getPriceTrends(
    itemId,
    startDate: startDate,
    endDate: now,
  );
}); 