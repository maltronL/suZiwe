import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../models/currency/currency_rate.dart';
import '../../app/theme.dart';

class RateChart extends StatelessWidget {
  final List<CurrencyRate> rates;
  final String currency;

  const RateChart({
    super.key,
    required this.rates,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          // Official Rate Line
          LineChartBarData(
            spots: _getSpots(true),
            isCurved: true,
            color: AppTheme.primaryColor,
            dotData: const FlDotData(show: false),
          ),
          // Black Market Rate Line
          LineChartBarData(
            spots: _getSpots(false),
            isCurved: true,
            color: AppTheme.secondaryColor,
            dotData: const FlDotData(show: false),
          ),
        ],
      ),
    );
  }

  List<FlSpot> _getSpots(bool isOfficial) {
    return rates.asMap().entries.map((entry) {
      final rate = isOfficial ? entry.value.officialRate : entry.value.blackMarketRate;
      return FlSpot(entry.key.toDouble(), rate);
    }).toList();
  }
} 