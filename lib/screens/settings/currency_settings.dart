import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme.dart';
import '../../providers/currency_providers.dart';
import '../../providers/auth_providers.dart';
import '../../components/currency/currency_selector.dart';
import '../../providers/user_profile_provider.dart';

class CurrencySettingsScreen extends ConsumerStatefulWidget {
  const CurrencySettingsScreen({super.key});

  @override
  ConsumerState<CurrencySettingsScreen> createState() => _CurrencySettingsScreenState();
}

class _CurrencySettingsScreenState extends ConsumerState<CurrencySettingsScreen> {
  String _selectedCurrency = 'ZWL';
  bool _isLoading = false;
  bool _autoConvert = true;  // Add state for auto-convert setting

  @override
  void initState() {
    super.initState();
    // Load current settings
    Future.microtask(() {
      final userProfile = ref.read(userProfileProvider).value;
      if (userProfile != null) {
        setState(() {
          _selectedCurrency = userProfile.currency;
          _autoConvert = userProfile.preferences['autoConvert'] ?? true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final exchangeRate = ref.watch(currencyRateProvider(_selectedCurrency));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Settings'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Currency Selection
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Preferred Currency',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  CurrencySelector(
                    selectedCurrency: _selectedCurrency,
                    onCurrencySelected: (currency) {
                      setState(() => _selectedCurrency = currency);
                    },
                  ),
                  if (_selectedCurrency != 'ZWL') ...[
                    const SizedBox(height: 16),
                    const Text(
                      'Exchange Rate',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    exchangeRate.when(
                      data: (rate) => Text(
                        '1 $_selectedCurrency = ${rate?.officialRate.toStringAsFixed(2) ?? 'N/A'} ZWL',
                        style: const TextStyle(fontSize: 16),
                      ),
                      loading: () => const CircularProgressIndicator(),
                      error: (error, _) => Text(
                        'Error: $error',
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Auto-conversion settings
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Auto-conversion Settings',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: const Text('Auto-convert to ZWL'),
                    subtitle: const Text(
                      'Automatically convert foreign currencies to ZWL when adding transactions',
                    ),
                    value: _autoConvert,
                    onChanged: (value) {
                      setState(() => _autoConvert = value);
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Save Button
          ElevatedButton(
            onPressed: _isLoading ? null : _saveCurrencySettings,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.secondaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: _isLoading
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text('Save Settings'),
          ),
        ],
      ),
    );
  }

  Future<void> _saveCurrencySettings() async {
    setState(() => _isLoading = true);

    try {
      final user = ref.read(currentUserProvider).value;
      if (user == null) throw Exception('User not authenticated');

      final currentProfile = ref.read(userProfileProvider).value;
      if (currentProfile == null) throw Exception('User profile not found');

      // Create updated profile with new settings
      final updatedProfile = currentProfile.copyWith(
        currency: _selectedCurrency,
        preferences: {
          ...currentProfile.preferences,
          'autoConvert': _autoConvert,
        },
      );
      // Save the updated profile
      await ref.read(userProfileNotifierProvider.notifier).updateProfile(updatedProfile);

      if (mounted) {
        // Update selected currency in the app
        ref.read(selectedCurrencyProvider.notifier).state = _selectedCurrency;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Settings saved successfully')),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}