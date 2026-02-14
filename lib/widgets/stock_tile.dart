import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../models/stock.dart';
import '../screens/stock_detail_screen.dart';

class StockTile extends StatelessWidget {
  const StockTile({super.key, required this.stock});

  final Stock stock;

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);
    return ListTile(
      title: Text('${stock.symbol} - ${stock.name}'),
      subtitle: Text('${t.t('price')}: ${stock.price.toStringAsFixed(2)} | P/E: ${stock.pe.toStringAsFixed(1)}'),
      trailing: Text('${(stock.dividendYield * 100).toStringAsFixed(1)}%'),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute<void>(builder: (_) => StockDetailScreen(stock: stock)),
      ),
    );
  }
}
