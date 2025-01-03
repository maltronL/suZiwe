import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class CurrencySelector extends ConsumerWidget {
  final String selectedCurrency;
  final Function(String) onCurrencySelected;

  const CurrencySelector({
    super.key,
    required this.selectedCurrency,
    required this.onCurrencySelected,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currencies = [
      {'code': 'ZWL', 'name': 'Zimbabwean Dollar'},
      {'code': 'USD', 'name': 'US Dollar'},
      {'code': 'GBP', 'name': 'British Pound'},
      {'code': 'EUR', 'name': 'Euro'},
      {'code': 'ZAR', 'name': 'South African Rand'},
    ];

    return DropdownButtonFormField<String>(
      isExpanded: true,
      value: selectedCurrency,
      decoration: const InputDecoration(
        labelText: 'Currency',
        border: OutlineInputBorder(),
      ),
      items: currencies.map((currency) {
        return DropdownMenuItem(
          value: currency['code'],
          child: Text('${currency['code']} - ${currency['name']}'),
        );
      }).toList(),
      onChanged: (value) => onCurrencySelected(value!),
    );
  }
} 