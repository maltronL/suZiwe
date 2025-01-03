import 'package:flutter_test/flutter_test.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:suziwe/services/currency_service.dart';
import 'package:suziwe/models/currency/currency_rate.dart';
import 'package:suziwe/models/currency/rate_alert.dart';

void main() {
  late FakeFirebaseFirestore fakeFirestore;
  late CurrencyService currencyService;
  late CurrencyRate testRate;
  final now = DateTime.now();

  setUp(() {
    fakeFirestore = FakeFirebaseFirestore();
    currencyService = CurrencyService(firestore: fakeFirestore, userId: 'test-user');
    
    testRate = CurrencyRate(
      id: 'rate-1',
      fromCurrency: 'USD',
      toCurrency: 'ZWL',
      officialRate: 5000.0,
      blackMarketRate: 5500.0,
      timestamp: now,
      location: 'Harare',
      source: 'Bank',
      submittedBy: 'test-user',
      isVerified: true,
      metadata: {'type': 'latest'},
    );
  });

  group('CurrencyService', () {
    test('should get latest rates', () async {
      await fakeFirestore
          .collection('currency_rates')
          .doc('latest')
          .set({
            'rates': {
              'USD': 5000.0,
              'GBP': 6000.0,
            }
          });

      final rates = await currencyService.getLatestRates();

      expect(rates['USD'], 5000.0);
      expect(rates['GBP'], 6000.0);
    });

    test('should watch latest rates', () async {
      await fakeFirestore
          .collection('currency_rates')
          .doc('latest')
          .set({
            'rates': {
              'USD': 5000.0,
            }
          });

      final stream = currencyService.watchLatestRates();

      await expectLater(
        stream,
        emits(isA<Map<String, double>>()
          .having((rates) => rates['USD'], 'USD rate', 5000.0)),
      );
    });

    test('should submit rate', () async {
      await currencyService.submitRate(
        fromCurrency: 'USD',
        toCurrency: 'ZWL',
        rate: 5000.0,
        isOfficial: true,
        location: 'Harare',
      );

      final doc = await fakeFirestore
          .collection('currency_rates')
          .get();

      expect(doc.docs.isNotEmpty, true);
      final data = doc.docs.first.data();
      expect(data['fromCurrency'], 'USD');
      expect(data['rate'], 5000.0);
    });

    test('should manage rate alerts', () async {
      final testAlert = RateAlert(
        id: 'alert-1',
        currency: 'USD',
        condition: 'above',
        threshold: 5000.0,
        createdAt: now,
        userId: 'test-user',
        isActive: true,
      );

      // Add alert
      await currencyService.addRateAlert(testAlert);

      // Get alerts
      final alerts = await currencyService.getRateAlerts();
      expect(alerts.length, 1);
      expect(alerts.first.currency, 'USD');
      expect(alerts.first.threshold, 5000.0);

      // Delete alert
      await currencyService.deleteRateAlert(testAlert.id);
      final updatedAlerts = await currencyService.getRateAlerts();
      expect(updatedAlerts, isEmpty);
    });

    test('should handle missing latest rates', () async {
      final rates = await currencyService.getLatestRates();
      expect(rates, {'USD': 1.0});
    });

    test('should handle rate submission validation', () async {
      expect(
        () => currencyService.submitRate(
          fromCurrency: '',
          toCurrency: 'ZWL',
          rate: -1.0,
          isOfficial: true,
          location: 'Harare',
        ),
        throwsException,
      );
    });
  });
} 