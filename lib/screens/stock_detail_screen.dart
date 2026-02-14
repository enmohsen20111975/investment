import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../models/stock.dart';
import '../widgets/disclaimer_banner.dart';

class StockDetailScreen extends StatelessWidget {
  const StockDetailScreen({super.key, required this.stock});

  final Stock stock;

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(stock.symbol)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const DisclaimerBanner(),
          Text('${t.t('analysis')}: ${stock.analysis}'),
          const SizedBox(height: 8),
          Text('${t.t('price')}: ${stock.price.toStringAsFixed(2)}'),
          Text(
            '${t.t('supportResistance')}: ${stock.support.toStringAsFixed(2)} / ${stock.resistance.toStringAsFixed(2)}',
          ),
          if (stock.isBuyAlert)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Chip(label: Text(t.t('buyAlert'))),
            ),
          const SizedBox(height: 12),
          SizedBox(
            height: 220,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: List<FlSpot>.generate(
                      stock.oneYearPrices.length,
                      (index) => FlSpot(index.toDouble(), stock.oneYearPrices[index]),
                    ),
                    isCurved: true,
                    barWidth: 3,
                    dotData: const FlDotData(show: false),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            t.t('dividendHistory'),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          ...stock.dividendHistory
              .map((row) => Text('${row['year']}: ${row['amount']}')),
        ],
      ),
    );
  }
}
