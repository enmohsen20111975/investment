import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';

class DisclaimerScreen extends StatelessWidget {
  const DisclaimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(t.t('disclaimerTitle'))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(t.t('disclaimerLong')),
      ),
    );
  }
}
