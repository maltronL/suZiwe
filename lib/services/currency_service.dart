import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/currency/currency_rate.dart';
import '../models/currency/rate_alert.dart';


class CurrencyService {
  final FirebaseFirestore _firestore;
  final String? _userId;

  CurrencyService({FirebaseFirestore? firestore, String? userId})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        _userId = userId;

  // Rate Alerts
  Future<List<RateAlert>> getRateAlerts() async {
    try {
      if (_userId == null) throw Exception('User not authenticated');
      
      final snapshot = await _firestore
          .collection('users')
          .doc(_userId)
          .collection('rate_alerts')
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => RateAlert.fromJson({
                ...doc.data(),
                'id': doc.id,
                'createdAt': (doc.data()['createdAt'] as Timestamp).toDate(),
              }))
          .toList();
    } catch (e) {
      throw Exception('Failed to load rate alerts: $e');
    }
  }

  Future<void> addRateAlert(RateAlert alert) async {
    try {
      if (_userId == null) throw Exception('User not authenticated');

      await _firestore
          .collection('users')
          .doc(_userId)
          .collection('rate_alerts')
          .doc(alert.id)
          .set({
        ...alert.toJson(),
        'createdAt': Timestamp.fromDate(alert.createdAt),
      });
    } catch (e) {
      throw Exception('Failed to add rate alert: $e');
    }
  }

  Future<void> deleteRateAlert(String id) async {
    try {
      if (_userId == null) throw Exception('User not authenticated');

      await _firestore
          .collection('users')
          .doc(_userId)
          .collection('rate_alerts')
          .doc(id)
          .delete();
    } catch (e) {
      throw Exception('Failed to delete rate alert: $e');
    }
  }

  // Currency Rates
  Future<Map<String, double>> getLatestRates() async {
    try {
      final doc = await _firestore
          .collection('currency_rates')
          .doc('latest')
          .get();

      if (!doc.exists) {
        return {'USD': 1.0};
      }

      return Map<String, double>.from(doc.data()?['rates'] ?? {'USD': 1.0});
    } catch (e) {
      throw Exception('Failed to fetch latest rates: $e');
    }
  }

  Stream<Map<String, double>> watchLatestRates() {
    return _firestore
        .collection('currency_rates')
        .doc('latest')
        .snapshots()
        .map((snapshot) => 
            Map<String, double>.from(snapshot.data()?['rates'] ?? {'USD': 1.0}));
  }

  Future<void> submitRate({
    required String fromCurrency,
    required String toCurrency,
    required double rate,
    required bool isOfficial,
    required String location,
  }) async {
    try {
      if (_userId == null) throw Exception('User not authenticated');

      final currencyRate = CurrencyRate(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        officialRate: isOfficial ? rate : 0.0,
        blackMarketRate: isOfficial ? 0.0 : rate,
        timestamp: DateTime.now(),
        location: location,
        source: isOfficial ? 'Bank' : 'User',
        submittedBy: _userId,
        isVerified: false,
        metadata: {
          'submissionType': isOfficial ? 'official' : 'market',
          'deviceLocation': location,
        },
      );

      await _firestore
          .collection('currency_rates')
          .doc(currencyRate.id)
          .set(currencyRate.toJson());
    } catch (e) {
      throw Exception('Failed to submit rate: $e');
    }
  }
} 