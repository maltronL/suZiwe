import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../models/currency/currency_rate.dart';
import '../../../utils/date_formatter.dart';
import '../../../app/theme.dart';

class RateDetailsSheet extends StatelessWidget {
  final CurrencyRate rate;

  const RateDetailsSheet({
    super.key,
    required this.rate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: 16,
        left: 16,
        right: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${rate.fromCurrency} to ${rate.toCurrency} Rate Details',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const Divider(),

          // Rate Details
          _buildDetailRow(
            'Official Rate',
            rate.officialRate.toStringAsFixed(2),
          ),
          _buildDetailRow(
            'Black Market Rate',
            rate.blackMarketRate.toStringAsFixed(2),
          ),
          _buildDetailRow(
            'Location',
            rate.location,
          ),
          _buildDetailRow(
            'Date',
            DateFormatter.formatDateTime(rate.timestamp),
          ),
          if (rate.source != null)
            _buildDetailRow('Source', rate.source!),
          if (rate.submittedBy != null)
            _buildDetailRow('Submitted By', rate.submittedBy!),
          _buildDetailRow(
            'Status',
            rate.isVerified ? 'Verified' : 'Pending Verification',
            valueColor: rate.isVerified ? Colors.green : Colors.orange,
          ),

          const SizedBox(height: 16),

          // Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.share),
                  label: const Text('Share'),
                  onPressed: () {
                    // Implement share functionality
                    context.pop();
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.primaryColor,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.notifications),
                  label: const Text('Set Alert'),
                  onPressed: () {
                    // Navigate to rate alert setup
                    context.pop();
                    Navigator.pushNamed(context, '/rate-alerts');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 16,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
} 