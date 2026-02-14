import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../models/ai_recommendation.dart';

class PortfolioCard extends StatelessWidget {
  const PortfolioCard({super.key, required this.recommendation});

  final AiRecommendation recommendation;

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.t('recommendedPortfolio'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...recommendation.allocation.entries
                .map((entry) => Text('${entry.key}: ${entry.value.toStringAsFixed(0)}%')),
            const SizedBox(height: 8),
            Text('EGX30: ${recommendation.egx30.toStringAsFixed(0)}'),
            Text('Inflation: ${recommendation.inflation.toStringAsFixed(1)}%'),
            Text(t.t('inflationNote')),
            const SizedBox(height: 6),
            Text(recommendation.note),
          ],
        ),
      ),
    );
  }
}
