import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(t.t('freePlan')),
          const SizedBox(height: 8),
          Text(t.t('premiumTitle')),
          Text('- ${t.t('premium1')}'),
          Text('- ${t.t('premium2')}'),
          Text('- ${t.t('premium3')}'),
          const SizedBox(height: 12),
          const FilledButton(
            onPressed: null,
            child: Text('RevenueCat (coming soon)'),
          ),
          const SizedBox(height: 12),
          Text(t.t('admobPlaceholder')),
        ],
      ),
    );
  }
}
