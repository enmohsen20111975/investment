import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/app_providers.dart';
import '../widgets/stock_tile.dart';

class StocksScreen extends ConsumerWidget {
  const StocksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stocks = ref.watch(stocksProvider);
    return ListView.builder(
      itemCount: stocks.length,
      itemBuilder: (_, index) => StockTile(stock: stocks[index]),
    );
  }
}
