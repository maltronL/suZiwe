import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme.dart';
import '../../models/currency/currency_rate.dart';
import '../../providers/currency_providers.dart';
import '../../components/currency/rate_chart.dart';
import '../../components/currency/rate_card.dart';
import '../../components/currency/sheets/add_rate_sheet.dart';
import '../../components/currency/sheets/rate_details_sheet.dart';
import '../../utils/date_formatter.dart';

class CurrencyScreen extends ConsumerStatefulWidget {
  const CurrencyScreen({super.key});

  @override
  ConsumerState<CurrencyScreen> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends ConsumerState<CurrencyScreen> {
  DateTime _startDate = DateTime.now().subtract(const Duration(days: 30));
  DateTime _endDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    // Start rate updates when screen loads
    Future.microtask(() {
      ref.invalidate(currencyRatesStreamProvider);
    });
  }

  @override
  Widget build(BuildContext context) {
    final selectedCurrency = ref.watch(selectedCurrencyProvider);
    final currencyRates = ref.watch(currencyRatesStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Rates'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddRateSheet(context),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.invalidate(currencyRatesStreamProvider);
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(currencyRatesStreamProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Currency Selector
            DropdownButtonFormField<String>(
              value: selectedCurrency,
              decoration: const InputDecoration(
                labelText: 'Select Currency',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'ZWL', child: Text('Zimbabwean Dollar')),
                DropdownMenuItem(value: 'USD', child: Text('US Dollar')),
                DropdownMenuItem(value: 'ZAR', child: Text('South African Rand')),
                DropdownMenuItem(value: 'GBP', child: Text('British Pound')),
                DropdownMenuItem(value: 'EUR', child: Text('Euro')),
              ],
              onChanged: (value) {
                if (value != null) {
                  ref.read(selectedCurrencyProvider.notifier).state = value;
                }
              },
            ),
            const SizedBox(height: 16),

            // Date Range Selector
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    icon: const Icon(Icons.calendar_today),
                    label: Text(DateFormatter.format(_startDate)),
                    onPressed: () => _selectDate(context, true),
                  ),
                ),
                const Text(' to '),
                Expanded(
                  child: TextButton.icon(
                    icon: const Icon(Icons.calendar_today),
                    label: Text(DateFormatter.format(_endDate)),
                    onPressed: () => _selectDate(context, false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Rate Chart
            SizedBox(
              height: 200,
              child: currencyRates.when(
                data: (rates) {
                  final rate = rates[selectedCurrency] ?? 0.0;
                  final currencyRate = CurrencyRate(
                    id: DateTime.now().toString(),
                    fromCurrency: selectedCurrency,
                    toCurrency: 'ZWL',
                    officialRate: rate,
                    blackMarketRate: rate * 1.1,
                    timestamp: DateTime.now(),
                    location: 'Harare',
                    source: 'System',
                    submittedBy: 'System',
                    isVerified: true,
                    metadata: {'type': 'latest'},
                  );
                  return RateChart(
                    rates: [currencyRate],
                    currency: selectedCurrency,
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(child: Text('Error: $error')),
              ),
            ),
            const SizedBox(height: 16),

            // Latest Rates List
            const Text(
              'Latest Rates',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            currencyRates.when(
              data: (rates) {
                final rate = CurrencyRate(
                  id: DateTime.now().toString(),
                  fromCurrency: selectedCurrency,
                  toCurrency: 'ZWL',
                  officialRate: rates[selectedCurrency] ?? 0.0,
                  blackMarketRate: (rates[selectedCurrency] ?? 0.0) * 1.1,
                  timestamp: DateTime.now(),
                  location: 'Harare',
                  source: 'System',
                  submittedBy: 'System',
                  isVerified: true,
                  metadata: {'type': 'latest'},
                );
                
                return RateCard(
                  rate: rate,
                  onTap: () => _showRateDetails(context, rate),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStartDate ? _startDate : _endDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        if (isStartDate) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  void _showAddRateSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => const AddRateSheet(),
    );
  }

  void _showRateDetails(BuildContext context, CurrencyRate rate) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => RateDetailsSheet(rate: rate),
    );
  }
}