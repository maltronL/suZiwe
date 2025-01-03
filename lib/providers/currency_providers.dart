import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/currency/currency_rate.dart';
import '../models/currency/rate_alert.dart';
import '../services/currency_service.dart';
import 'auth_providers.dart';

// Currency service provider with user context
final currencyServiceProvider = Provider<CurrencyService>((ref) {
  final userId = ref.watch(currentUserProvider).value?.uid;
  return CurrencyService(userId: userId);
});

// Latest rates stream provider
final currencyRatesStreamProvider = StreamProvider<Map<String, double>>((ref) {
  return ref.watch(currencyServiceProvider).watchLatestRates();
});

// Currency rate provider for specific currency
final currencyRateProvider = FutureProvider.family<CurrencyRate?, String>((ref, currency) async {
  if (currency == 'ZWL') return null;

  final rates = await ref.watch(currencyRatesStreamProvider.future);
  if (!rates.containsKey(currency)) return null;

  return CurrencyRate(
    id: DateTime.now().toString(),
    fromCurrency: currency,
    toCurrency: 'ZWL',
    officialRate: rates[currency] ?? 0.0,
    blackMarketRate: (rates[currency] ?? 0.0) * 1.1,
    timestamp: DateTime.now(),
    location: 'System',
    source: 'System',
    submittedBy: 'System',
    isVerified: true,
    metadata: {'type': 'latest'},
  );
});

// Rate management notifier
class CurrencyRateNotifier extends StateNotifier<AsyncValue<Map<String, double>>> {
  final CurrencyService _currencyService;

  CurrencyRateNotifier(this._currencyService) : super(const AsyncValue.loading());

  Future<void> startRateUpdates() async {
    try {
      final rates = await _currencyService.getLatestRates();
      state = AsyncValue.data(rates);

      _currencyService.watchLatestRates().listen(
            (rates) => state = AsyncValue.data(rates),
        onError: (error) => state = AsyncValue.error(error, StackTrace.current),
      );
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> submitRate({
    required String fromCurrency,
    required String toCurrency,
    required double rate,
    required bool isOfficial,
    required String location,
  }) async {
    try {
      await _currencyService.submitRate(
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        rate: rate,
        isOfficial: isOfficial,
        location: location,
      );
    } catch (e) {
      throw Exception('Failed to submit rate: $e');
    }
  }
}

// Rate management provider
final currencyRateManagerProvider = StateNotifierProvider<CurrencyRateNotifier, AsyncValue<Map<String, double>>>((ref) {
  return CurrencyRateNotifier(ref.watch(currencyServiceProvider));
});

// Selected currency state provider
final selectedCurrencyProvider = StateProvider<String>((ref) => 'USD');

// Rate alerts provider implementation remains the same
final rateAlertsProvider = StateNotifierProvider<RateAlertsNotifier, AsyncValue<List<RateAlert>>>((ref) {
  final currencyService = ref.watch(currencyServiceProvider);
  return RateAlertsNotifier(currencyService);
});

class RateAlertsNotifier extends StateNotifier<AsyncValue<List<RateAlert>>> {
  final CurrencyService _currencyService;

  RateAlertsNotifier(this._currencyService) : super(const AsyncValue.loading()) {
    loadAlerts();
  }

  Future<void> loadAlerts() async {
    try {
      state = const AsyncValue.loading();
      final alerts = await _currencyService.getRateAlerts();
      state = AsyncValue.data(alerts);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> addAlert(RateAlert alert) async {
    try {
      await _currencyService.addRateAlert(alert);
      await loadAlerts();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> deleteAlert(String id) async {
    try {
      await _currencyService.deleteRateAlert(id);
      await loadAlerts();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}