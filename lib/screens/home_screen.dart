import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_strings.dart';
import '../providers/app_providers.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/portfolio_card.dart';
import 'premium_screen.dart';
import 'stocks_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppStrings.of(context);
    final recommendation = ref.watch(recommendationProvider);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(t.t('dashboard')),
          bottom: TabBar(
            tabs: [
              Tab(text: t.t('home')),
              Tab(text: t.t('stocks')),
              Tab(text: t.t('premium')),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const DisclaimerBanner(),
                if (recommendation != null) PortfolioCard(recommendation: recommendation),
                Card(
                  child: ListTile(
                    title: Text(t.t('portfolioValue')),
                    subtitle: Text(t.t('mockValue')),
                  ),
                ),
              ],
            ),
            const StocksScreen(),
            const PremiumScreen(),
          ],
        ),
      ),
    );
  }
}
