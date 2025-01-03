import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mockito/mockito.dart';
import 'package:suziwe/providers/currency_providers.dart';
import 'package:suziwe/providers/auth_providers.dart';
import 'package:suziwe/services/currency_service.dart';
import 'package:suziwe/models/currency/currency_rate.dart';
import 'package:suziwe/models/currency/rate_alert.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MockCurrencyService extends Mock implements CurrencyService {}
class MockUser extends Mock implements User {}

void main() {
  late ProviderContainer container;
  late MockCurrencyService mockService;
  late MockUser mockUser;
  late CurrencyRate testRate;
  final now = DateTime.now();

  setUp(() {
    mockService = MockCurrencyService();
    mockUser = MockUser();
    when(mockUser.uid).thenReturn('test-user-id');

    testRate = CurrencyRate(
      id: 'rate-1',
      fromCurrency: 'USD',
      toCurrency: 'ZWL',
      officialRate: 5000.0,
      blackMarketRate: 5500.0,
      timestamp: now,
      location: 'Harare',
      source: 'Bank',
      submittedBy: 'test-user-id',
      isVerified: true,
      metadata: {'type': 'latest'},
    );

    container = ProviderContainer(
      overrides: [
        currentUserProvider.overrideWith(
          (ref) => Stream.value(mockUser),
        ),
        currencyServiceProvider.overrideWithValue(mockService),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('CurrencyProviders', () {
    test('should stream latest rates', () async {
      final testRates = {'USD': 5000.0, 'GBP': 6000.0};
      
      when(mockService.watchLatestRates())
          .thenAnswer((_) => Stream.value(testRates));

      final rates = await container.read(currencyRatesStreamProvider.future);
      
      expect(rates['USD'], 5000.0);
      expect(rates['GBP'], 6000.0);
    });

    test('should get currency rate for specific currency', () async {
      final testRates = {'USD': 5000.0};
      
      when(mockService.watchLatestRates())
          .thenAnswer((_) => Stream.value(testRates));

      final rate = await container.read(currencyRateProvider('USD').future);
      
      expect(rate?.fromCurrency, 'USD');
      expect(rate?.toCurrency, 'ZWL');
      expect(rate?.officialRate, 5000.0);
      expect(rate?.blackMarketRate, 5500.0); // 5000 * 1.1
    });

    test('should handle rate submission', () async {
      when(mockService.submitRate(
        fromCurrency: 'USD',
        toCurrency: 'ZWL',
        rate: 5000.0,
        isOfficial: true,
        location: 'Harare',
      )).thenAnswer((_) async => {});

      final notifier = container.read(currencyRateManagerProvider.notifier);
      
      await notifier.submitRate(
        fromCurrency: 'USD',
        toCurrency: 'ZWL',
        rate: 5000.0,
        isOfficial: true,
        location: 'Harare',
      );

      verify(mockService.submitRate(
        fromCurrency: 'USD',
        toCurrency: 'ZWL',
        rate: 5000.0,
        isOfficial: true,
        location: 'Harare',
      )).called(1);
    });

    test('should manage rate alerts', () async {
      final testAlert = RateAlert(
        id: 'alert-1',
        currency: 'USD',
        condition: 'above',
        threshold: 5000.0,
        createdAt: now,
        userId: 'test-user-id',
        isActive: true,
      );

      when(mockService.getRateAlerts())
          .thenAnswer((_) async => [testAlert]);

      final notifier = container.read(rateAlertsProvider.notifier);
      await notifier.loadAlerts();

      final alerts = container.read(rateAlertsProvider).value;
      expect(alerts?.length, 1);
      expect(alerts?.first.currency, 'USD');
      expect(alerts?.first.condition, 'above');
      expect(alerts?.first.threshold, 5000.0);
    });

    test('should handle selected currency state', () async {
      container.read(selectedCurrencyProvider.notifier).state = 'GBP';
      
      final selectedCurrency = container.read(selectedCurrencyProvider);
      expect(selectedCurrency, 'GBP');
    });
  });
} 