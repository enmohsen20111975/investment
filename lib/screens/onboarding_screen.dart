import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_strings.dart';
import '../models/user_profile.dart';
import '../providers/app_providers.dart';
import 'home_screen.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final TextEditingController ageController = TextEditingController(text: '30');
  final TextEditingController capitalController = TextEditingController(text: '100000');

  String risk = 'medium';
  String preference = 'dividends';
  bool halalOnly = true;
  bool loading = false;

  Future<void> submit() async {
    setState(() => loading = true);

    final profile = UserProfile(
      age: int.tryParse(ageController.text) ?? 30,
      capital: double.tryParse(capitalController.text) ?? 100000,
      risk: risk,
      preference: preference,
      halalOnly: halalOnly,
    );

    ref.read(userProfileProvider.notifier).state = profile;
    final rec = await ref.read(apiServiceProvider).getRecommendation(profile);
    ref.read(recommendationProvider.notifier).state = rec;
    await ref.read(cacheServiceProvider).saveRecommendation(rec);

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
    );
  }

  @override
  void dispose() {
    ageController.dispose();
    capitalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(t.t('appName'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: ageController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: t.t('age')),
          ),
          TextField(
            controller: capitalController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: t.t('capital')),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: risk,
            decoration: InputDecoration(labelText: t.t('risk')),
            items: [
              DropdownMenuItem(value: 'low', child: Text(t.t('riskLow'))),
              DropdownMenuItem(value: 'medium', child: Text(t.t('riskMedium'))),
              DropdownMenuItem(value: 'high', child: Text(t.t('riskHigh'))),
            ],
            onChanged: (value) => setState(() => risk = value ?? 'medium'),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: preference,
            decoration: InputDecoration(labelText: t.t('preference')),
            items: [
              DropdownMenuItem(value: 'dividends', child: Text(t.t('prefDividends'))),
              DropdownMenuItem(value: 'growth', child: Text(t.t('prefGrowth'))),
            ],
            onChanged: (value) => setState(() => preference = value ?? 'dividends'),
          ),
          SwitchListTile(
            title: Text(t.t('halalOnly')),
            value: halalOnly,
            onChanged: (value) => setState(() => halalOnly = value),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: loading ? null : submit,
            child: Text(loading ? t.t('loading') : t.t('getRecommendation')),
          ),
        ],
      ),
    );
  }
}
