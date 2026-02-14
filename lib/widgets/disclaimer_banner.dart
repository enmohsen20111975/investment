import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../screens/disclaimer_screen.dart';

class DisclaimerBanner extends StatelessWidget {
  const DisclaimerBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);
    return Card(
      color: Colors.amber.shade100,
      child: ListTile(
        title: Text(t.t('disclaimerShort')),
        trailing: TextButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(builder: (_) => const DisclaimerScreen()),
          ),
          child: Text(t.t('disclaimerBtn')),
        ),
      ),
    );
  }
}
