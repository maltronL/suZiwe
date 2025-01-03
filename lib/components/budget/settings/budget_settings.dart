import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../app/theme.dart';
import '../../../models/budget/budget_model.dart';
import '../../../providers/budget_providers.dart';

class BudgetSettings extends ConsumerWidget {
  const BudgetSettings({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budget = ref.watch(currentBudgetProvider).value;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildGeneralSection(context, budget),
        const SizedBox(height: 16),
        _buildCategorySection(context, budget),
        const SizedBox(height: 16),
        _buildNotificationSection(context),
        const SizedBox(height: 16),
        _buildCurrencySection(context, budget),
      ],
    );
  }

  Widget _buildGeneralSection(BuildContext context, Budget? budget) {
    return _SettingsSection(
      title: 'General Settings',
      children: [
        _SettingsTile(
          title: 'Budget Name',
          subtitle: budget?.name ?? 'Current Budget',
          icon: Icons.edit,
          onTap: () => _showBudgetNameDialog(context),
        ),
        _SettingsTile(
          title: 'Budget Period',
          subtitle: 'Monthly',
          icon: Icons.calendar_today,
          onTap: () => _showBudgetPeriodDialog(context),
        ),
        _SettingsTile(
          title: 'Total Budget',
          subtitle: 'ZWL ${budget?.totalBudget.toStringAsFixed(2) ?? "0.00"}',
          icon: Icons.account_balance_wallet,
          onTap: () => _showTotalBudgetDialog(context),
        ),
      ],
    );
  }

  Widget _buildCategorySection(BuildContext context, Budget? budget) {
    return _SettingsSection(
      title: 'Category Management',
      children: [
        _SettingsTile(
          title: 'Manage Categories',
          subtitle: '${budget?.categoryLimits.length ?? 0} categories',
          icon: Icons.category,
          onTap: () => _showCategoryManagementSheet(context),
        ),
        _SettingsTile(
          title: 'Category Limits',
          subtitle: 'Set spending limits',
          icon: Icons.warning,
          onTap: () => _showCategoryLimitsSheet(context),
        ),
      ],
    );
  }

  Widget _buildNotificationSection(BuildContext context) {
    return _SettingsSection(
      title: 'Notifications',
      children: [
        _SettingsTile(
          title: 'Budget Alerts',
          subtitle: 'When nearing limits',
          icon: Icons.notifications,
          trailing: Switch(
            value: true,
            onChanged: (value) => _toggleBudgetAlerts(context, value),
          ),
        ),
        _SettingsTile(
          title: 'Weekly Summary',
          subtitle: 'Spending overview',
          icon: Icons.summarize,
          trailing: Switch(
            value: true,
            onChanged: (value) => _toggleWeeklySummary(context, value),
          ),
        ),
      ],
    );
  }

  Widget _buildCurrencySection(BuildContext context, Budget? budget) {
    return _SettingsSection(
      title: 'Currency Settings',
      children: [
        _SettingsTile(
          title: 'Primary Currency',
          subtitle: budget?.currency ?? 'ZWL',
          icon: Icons.currency_exchange,
          onTap: () => _showCurrencySelectionDialog(context),
        ),
        _SettingsTile(
          title: 'Exchange Rate Updates',
          subtitle: 'Automatic',
          icon: Icons.sync,
          onTap: () => _showExchangeRateSettingsDialog(context),
        ),
      ],
    );
  }

  void _showBudgetNameDialog(BuildContext context) {
    // Implementation for budget name dialog
  }

  void _showBudgetPeriodDialog(BuildContext context) {
    // Implementation for budget period dialog
  }

  void _showTotalBudgetDialog(BuildContext context) {
    // Implementation for total budget dialog
  }

  void _showCategoryManagementSheet(BuildContext context) {
    // Implementation for category management sheet
  }

  void _showCategoryLimitsSheet(BuildContext context) {
    // Implementation for category limits sheet
  }

  void _toggleBudgetAlerts(BuildContext context, bool value) {
    // Implementation for toggling budget alerts
  }

  void _toggleWeeklySummary(BuildContext context, bool value) {
    // Implementation for toggling weekly summary
  }

  void _showCurrencySelectionDialog(BuildContext context) {
    // Implementation for currency selection dialog
  }

  void _showExchangeRateSettingsDialog(BuildContext context) {
    // Implementation for exchange rate settings dialog
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsSection({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title,
            style: const TextStyle(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        Card(
          elevation: 1,
          margin: EdgeInsets.zero,
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback? onTap;
  final Widget? trailing;

  const _SettingsTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryColor),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: trailing ?? const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
} 