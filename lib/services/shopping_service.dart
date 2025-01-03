import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/shopping/price_history.dart';
import '../models/shopping/store_item.dart';
import '../models/shopping/shopping_list.dart';


class ShoppingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Store Items Methods
  Future<List<StoreItem>> searchItems(String query) async {
    try {
      final snapshot = await _firestore
          .collection('store_items')
          .where('name', isGreaterThanOrEqualTo: query)
          .where('name', isLessThanOrEqualTo: '$query\uf8ff')
          .get();

      return snapshot.docs
          .map((doc) => StoreItem.fromJson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to search items: $e');
    }
  }

  Future<void> addStoreItem(StoreItem item) async {
    try {
      await _firestore
          .collection('store_items')
          .doc(item.id)
          .set(item.toJson());
    } catch (e) {
      throw Exception('Failed to add item: $e');
    }
  }

  Future<void> updatePrice(String itemId, PriceHistory priceUpdate) async {
    try {
      final docRef = _firestore.collection('store_items').doc(itemId);
      
      await _firestore.runTransaction((transaction) async {
        final doc = await transaction.get(docRef);
        if (!doc.exists) {
          throw Exception('Item not found');
        }

        final item = StoreItem.fromJson(doc.data()!);
        final updatedHistory = [...item.priceHistory, priceUpdate];
        
        transaction.update(docRef, {
          'price': priceUpdate.price,
          'lastUpdated': priceUpdate.date.toIso8601String(),
          'priceHistory': updatedHistory.map((h) => h.toJson()).toList(),
        });
      });
    } catch (e) {
      throw Exception('Failed to update price: $e');
    }
  }

  // Shopping List Methods
  Future<List<ShoppingList>> getUserLists(String userId) async {
    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('shopping_lists')
          .where('isArchived', isEqualTo: false)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => ShoppingList.fromJson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch shopping lists: $e');
    }
  }

  Future<void> createShoppingList(ShoppingList list) async {
    try {
      await _firestore
          .collection('users')
          .doc(list.userId)
          .collection('shopping_lists')
          .doc(list.id)
          .set(list.toJson());
    } catch (e) {
      throw Exception('Failed to create shopping list: $e');
    }
  }

  Future<void> updateShoppingList(ShoppingList list) async {
    try {
      await _firestore
          .collection('users')
          .doc(list.userId)
          .collection('shopping_lists')
          .doc(list.id)
          .update(list.toJson());
    } catch (e) {
      throw Exception('Failed to update shopping list: $e');
    }
  }

  Future<void> archiveShoppingList(String userId, String listId) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('shopping_lists')
          .doc(listId)
          .update({
        'isArchived': true,
        'completedAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      throw Exception('Failed to archive shopping list: $e');
    }
  }

  // Price Tracking Methods
  Stream<List<StoreItem>> getPriceAlerts(String userId) {
    return _firestore
        .collection('store_items')
        .where('reportCount', isGreaterThan: 5)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => StoreItem.fromJson(doc.data()))
            .toList());
  }

  Future<void> reportPrice(String itemId) async {
    try {
      await _firestore
          .collection('store_items')
          .doc(itemId)
          .update({
        'reportCount': FieldValue.increment(1),
      });
    } catch (e) {
      throw Exception('Failed to report price: $e');
    }
  }
} 