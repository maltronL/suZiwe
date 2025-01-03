import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme.dart';
import '../../models/currency/rate_alert.dart';
import '../../providers/currency_providers.dart';

class RateAlertsSheet extends ConsumerStatefulWidget {
  const RateAlertsSheet({super.key});

  @override
  ConsumerState<RateAlertsSheet> createState() => _RateAlertsSheetState();
}

class _RateAlertsSheetState extends ConsumerState<RateAlertsSheet> {
  final _formKey = GlobalKey<FormState>();
  final _thresholdController = TextEditingController();
  String _selectedCurrency = 'USD';
  String _selectedCondition = 'above';

  @override
  void dispose() {
    _thresholdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final alerts = ref.watch(rateAlertsProvider);

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: alerts.when(
                  loading: () => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  error: (error, stack) => Center(
                    child: Text('Error: $error'),
                  ),
                  data: (alertsList) => ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: alertsList.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return _buildAddAlertForm();
                      }
                      final alert = alertsList[index - 1];
                      return _buildAlertCard(alert);
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 1,
          ),
        ],
      ),
      child: Row(
        children: [
          const Text(
            'Rate Alerts',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildAddAlertForm() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Add New Alert',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedCurrency,
                decoration: const InputDecoration(
                  labelText: 'Currency',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'ZWL', child: Text('ZWL')),
                  DropdownMenuItem(value: 'USD', child: Text('USD')),
                  DropdownMenuItem(value: 'ZAR', child: Text('ZAR')),
                  DropdownMenuItem(value: 'GBP', child: Text('GBP')),
                  DropdownMenuItem(value: 'EUR', child: Text('EUR')),
                ],
                onChanged: (value) {
                  setState(() => _selectedCurrency = value!);
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedCondition,
                      decoration: const InputDecoration(
                        labelText: 'Condition',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'above',
                          child: Text('Above'),
                        ),
                        DropdownMenuItem(
                          value: 'below',
                          child: Text('Below'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() => _selectedCondition = value!);
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _thresholdController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Threshold',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Required';
                        }
                        if (double.tryParse(value) == null) {
                          return 'Invalid number';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _addAlert,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.secondaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Add Alert'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAlertCard(RateAlert alert) {
    return Card(
      child: ListTile(
        title: Text(
          '${alert.currency}/ZWL ${alert.condition} ${alert.threshold}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Created on ${_formatDate(alert.createdAt)}',
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: () => _deleteAlert(alert.id),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _addAlert() async {
    if (!_formKey.currentState!.validate()) return;

    final alert = RateAlert(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      currency: _selectedCurrency,
      condition: _selectedCondition,
      threshold: double.parse(_thresholdController.text),
      createdAt: DateTime.now(),
    );

    await ref.read(rateAlertsProvider.notifier).addAlert(alert);
    if (mounted) {
      _thresholdController.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Alert added successfully')),
      );
    }
  }

  void _deleteAlert(String id) async {
    await ref.read(rateAlertsProvider.notifier).deleteAlert(id);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Alert deleted')),
      );
    }
  }
} 