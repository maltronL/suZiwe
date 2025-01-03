import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme.dart';
import '../../models/budget/income_model.dart';
import '../../components/currency/currency_selector.dart';
import '../../components/common/custom_date_picker.dart';
import '../../components/common/income_category_selector.dart';
import '../../providers/currency_providers.dart';
import '../../providers/budget_providers.dart';
import '../../providers/auth_providers.dart';

class AddIncomeScreen extends ConsumerStatefulWidget {
  final String? budgetId;
  
  const AddIncomeScreen({
    super.key,
    this.budgetId,
  });

  @override
  ConsumerState<AddIncomeScreen> createState() => _AddIncomeScreenState();
}

class _AddIncomeScreenState extends ConsumerState<AddIncomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  String _selectedCurrency = 'ZWL';
  String _selectedCategory = 'Salary';
  DateTime _selectedDate = DateTime.now();
  bool _isRecurring = false;
  String _recurringPeriod = 'monthly';
  bool _isProcessing = false;

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final exchangeRate = ref.watch(currencyRateProvider(_selectedCurrency));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Income'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Amount',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter an amount';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            IncomeCategorySelector(
              selectedCategory: _selectedCategory,
              onCategorySelected: (category) {
                setState(() => _selectedCategory = category);
              },
            ),
            const SizedBox(height: 16),
            
            CurrencySelector(
              selectedCurrency: _selectedCurrency,
              onCurrencySelected: (currency) {
                setState(() => _selectedCurrency = currency);
              },
            ),
            const SizedBox(height: 16),
            
            CustomDatePicker(
              selectedDate: _selectedDate,
              onDateSelected: (date) {
                setState(() => _selectedDate = date);
              },
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description (Optional)',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            
            SwitchListTile(
              title: const Text('Recurring Income'),
              value: _isRecurring,
              onChanged: (value) {
                setState(() => _isRecurring = value);
              },
            ),
            
            if (_isRecurring) ...[
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _recurringPeriod,
                decoration: const InputDecoration(
                  labelText: 'Recurring Period',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'daily', child: Text('Daily')),
                  DropdownMenuItem(value: 'weekly', child: Text('Weekly')),
                  DropdownMenuItem(value: 'monthly', child: Text('Monthly')),
                  DropdownMenuItem(value: 'yearly', child: Text('Yearly')),
                ],
                onChanged: (value) {
                  setState(() => _recurringPeriod = value!);
                },
              ),
            ],
            
            const SizedBox(height: 32),
            
            ElevatedButton(
              onPressed: _isProcessing ? null : _handleSubmit,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _isProcessing
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Add Income'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isProcessing = true);

    try {
      final user = ref.read(currentUserProvider).value;
      if (user == null) throw Exception('User not authenticated');

      final amount = double.parse(_amountController.text);
      final currencyRates = ref.read(currencyRatesStreamProvider).value;
      final rate = currencyRates?[_selectedCurrency] ?? 1.0;

      final income = Income(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: user.uid,
        amount: amount,
        source: _selectedCategory,
        date: _selectedDate,
        currency: _selectedCurrency,
        exchangeRate: rate,
        description: _descriptionController.text,
        isRecurring: _isRecurring,
        recurringPeriod: _isRecurring ? _recurringPeriod : null,
        budgetId: widget.budgetId,
      );

      await ref.read(budgetServiceProvider).addIncome(income);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Income added successfully')),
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
        setState(() => _isProcessing = false);
      }
    }
  }
} 