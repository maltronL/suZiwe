import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/shopping/price_history.dart';
import '../models/shopping/shopping_item.dart';

class PriceHistoryService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Add price history entry
  Future<void> addPriceHistory(PriceHistory priceHistory) async {
    try {
      await _firestore
          .collection('price_history')
          .doc(priceHistory.id)
          .set(priceHistory.toJson());

      // Update shopping item's estimated price if it's more recent
      final itemDoc = await _firestore
          .collection('shopping_items')
          .doc(priceHistory.itemId)
          .get();

      if (itemDoc.exists) {
        final item = ShoppingItem.fromJson(itemDoc.data()!);
        if (!item.isPurchased) {
          await _firestore
              .collection('shopping_items')
              .doc(priceHistory.itemId)
              .update({
            'estimatedPrice': priceHistory.price,
            'currency': priceHistory.currency,
          });
        }
      }
    } catch (e) {
      throw Exception('Failed to add price history: $e');
    }
  }

  // Get price history for an item
  Stream<List<PriceHistory>> watchPriceHistory(
    String itemId, {
    DateTime? startDate,
    DateTime? endDate,
    int? limit,
  }) {
    Query query = _firestore
        .collection('price_history')
        .where('itemId', isEqualTo: itemId)
        .orderBy('date', descending: true);

    if (startDate != null) {
      query = query.where('date', isGreaterThanOrEqualTo: startDate);
    }

    if (endDate != null) {
      query = query.where('date', isLessThanOrEqualTo: endDate);
    }

    if (limit != null) {
      query = query.limit(limit);
    }

    return query.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return PriceHistory.fromJson(data);
      }).toList();
    });
  }

  // Get average price for an item over a period
  Future<Map<String, double>> getAveragePrices(
    String itemId, {
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final snapshot = await _firestore
          .collection('price_history')
          .where('itemId', isEqualTo: itemId)
          .where('date', isGreaterThanOrEqualTo: startDate)
          .where('date', isLessThanOrEqualTo: endDate)
          .get();

      final pricesByCurrency = <String, List<double>>{};
      
      for (final doc in snapshot.docs) {
        final priceHistory = PriceHistory.fromJson(doc.data());
        pricesByCurrency.putIfAbsent(priceHistory.currency, () => [])
            .add(priceHistory.price);
      }

      return pricesByCurrency.map((currency, prices) {
        final average = prices.reduce((a, b) => a + b) / prices.length;
        return MapEntry(currency, average);
      });
    } catch (e) {
      throw Exception('Failed to get average prices: $e');
    }
  }

  // Get price trends (percentage change over time)
  Future<Map<String, double>> getPriceTrends(
    String itemId, {
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final snapshot = await _firestore
          .collection('price_history')
          .where('itemId', isEqualTo: itemId)
          .where('date', isGreaterThanOrEqualTo: startDate)
          .where('date', isLessThanOrEqualTo: endDate)
          .orderBy('date')
          .get();

      final trendsByCurrency = <String, double>{};
      final pricesByCurrency = <String, List<double>>{};

      for (final doc in snapshot.docs) {
        final priceHistory = PriceHistory.fromJson(doc.data());
        pricesByCurrency.putIfAbsent(priceHistory.currency, () => [])
            .add(priceHistory.price);
      }

      pricesByCurrency.forEach((currency, prices) {
        if (prices.length >= 2) {
          final firstPrice = prices.first;
          final lastPrice = prices.last;
          final percentageChange = ((lastPrice - firstPrice) / firstPrice) * 100;
          trendsByCurrency[currency] = percentageChange;
        }
      });

      return trendsByCurrency;
    } catch (e) {
      throw Exception('Failed to get price trends: $e');
    }
  }
} 