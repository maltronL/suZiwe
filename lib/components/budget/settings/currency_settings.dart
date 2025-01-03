import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/theme.dart';
import '../../../providers/currency_providers.dart';


class CurrencySettings extends ConsumerWidget {
  const CurrencySettings({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currencyRates = ref.watch(currencyRatesStreamProvider);
    final selectedCurrency = ref.watch(selectedCurrencyProvider); // You might want to store this in a provider

    return Column(
      children: [
        _buildExchangeRateCard(
          context,
          currencyRates,
          selectedCurrency,
        ),
        const SizedBox(height: 16),
        _buildCurrencyPreferences(context, ref, selectedCurrency),
        const SizedBox(height: 16),
        _buildAutoUpdateSettings(context),
      ],
    );
  }

  Widget _buildExchangeRateCard(
      BuildContext context,
      AsyncValue<Map<String, double>> ratesAsync,
      String selectedCurrency,
      ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Current Exchange Rate',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ratesAsync.when(
              data: (rates) => _buildRateDisplay(
                context,
                rates,
                selectedCurrency,
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Text('Error: ${error.toString()}'),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildRateDisplay(
      BuildContext context,
      Map<String, double> rates,
      String selectedCurrency,
      ) {
    if (rates.isEmpty) return const Text('No rates available');

    final rate = rates[selectedCurrency] ?? 1.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$selectedCurrency/ZWL',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  rate.toStringAsFixed(2),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Consumer(
              builder: (context, ref, _) => IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () {
                  ref.refresh(currencyRatesStreamProvider);
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Last updated: ${_formatDate(DateTime.now())}',
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute}';
  }
}


  Widget _buildCurrencyPreferences(
      BuildContext context,
      WidgetRef ref,
      String selectedCurrency,
      ) {
    return Card(
      child: Column(
        children: [
          ListTile(
            title: const Text('Primary Currency'),
            subtitle: const Text('ZWL'),
            leading: const Icon(Icons.attach_money),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showCurrencySelector(context, ref, isPrimary: true),
          ),
          const Divider(height: 1),
          ListTile(
            title: const Text('Secondary Currency'),
            subtitle: Text(selectedCurrency),
            leading: const Icon(Icons.currency_exchange),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showCurrencySelector(context, ref, isPrimary: false),
          ),
        ],
      ),
    );
  }


  Widget _buildAutoUpdateSettings(BuildContext context) {
    return Card(
      child: Column(
        children: [
          SwitchListTile(
            title: const Text('Auto-update Exchange Rates'),
            subtitle: const Text('Update rates automatically'),
            value: true,
            onChanged: (value) => _toggleAutoUpdate(context, value),
          ),
          const Divider(height: 1),
          ListTile(
            title: const Text('Update Frequency'),
            subtitle: const Text('Every 6 hours'),
            leading: const Icon(Icons.timer),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showUpdateFrequencyDialog(context),
          ),
          const Divider(height: 1),
          ListTile(
            title: const Text('Rate Source'),
            subtitle: const Text('Reserve Bank of Zimbabwe'),
            leading: const Icon(Icons.source),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showRateSourceDialog(context),
          ),
        ],
      ),
    );
  }

  void _showCurrencySelector(BuildContext context, WidgetRef ref, {required bool isPrimary}) {
    showModalBottomSheet(
      context: context,
      builder: (context) => _CurrencySelectorSheet(
        isPrimary: isPrimary,
        onSelect: (currency) {
          if (!isPrimary) {
            ref.read(selectedCurrencyProvider.notifier).state = currency;
          }
          context.pop();
        },
      ),
    );
  }

  void _toggleAutoUpdate(BuildContext context, bool value) {
    // Implementation for toggling auto-update
  }

  void _showUpdateFrequencyDialog(BuildContext context) {
    // Implementation for update frequency dialog
  }

  void _showRateSourceDialog(BuildContext context) {
    // Implementation for rate source dialog
  }

class _CurrencySelectorSheet extends StatelessWidget {
  final bool isPrimary;
  final Function(String) onSelect;

  const _CurrencySelectorSheet({
    required this.isPrimary,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final currencies = [
      {'code': 'ZWL', 'name': 'Zimbabwean Dollar'},
      {'code': 'USD', 'name': 'US Dollar'},
      {'code': 'ZAR', 'name': 'South African Rand'}
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Text(
              'Select Currency',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.pop(context),
            ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: currencies.length,
              itemBuilder: (context, index) {
                final currency = currencies[index];
                return ListTile(
                  title: Text(currency['name']!),
                  subtitle: Text(currency['code']!),
                  trailing: currency['code'] == (isPrimary ? 'ZWL' : 'USD')
                      ? const Icon(
                    Icons.check_circle,
                    color: AppTheme.primaryColor,
                  )
                      : null,
                  onTap: () => onSelect(currency['code']!),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}