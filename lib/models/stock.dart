class Stock {
  Stock({
    required this.symbol,
    required this.name,
    required this.price,
    required this.pe,
    required this.dividendYield,
    required this.support,
    required this.resistance,
    required this.analysis,
    required this.oneYearPrices,
    required this.dividendHistory,
  });

  final String symbol;
  final String name;
  final double price;
  final double pe;
  final double dividendYield;
  final double support;
  final double resistance;
  final String analysis;
  final List<double> oneYearPrices;
  final List<Map<String, String>> dividendHistory;

  bool get isBuyAlert => (price - support).abs() / support <= 0.03;

  Map<String, dynamic> toJson() => {
        'symbol': symbol,
        'name': name,
        'price': price,
        'pe': pe,
        'dividendYield': dividendYield,
        'support': support,
        'resistance': resistance,
        'analysis': analysis,
        'oneYearPrices': oneYearPrices,
        'dividendHistory': dividendHistory,
      };

  factory Stock.fromJson(Map<String, dynamic> json) => Stock(
        symbol: json['symbol'] as String,
        name: json['name'] as String,
        price: (json['price'] as num).toDouble(),
        pe: (json['pe'] as num).toDouble(),
        dividendYield: (json['dividendYield'] as num).toDouble(),
        support: (json['support'] as num).toDouble(),
        resistance: (json['resistance'] as num).toDouble(),
        analysis: json['analysis'] as String,
        oneYearPrices: (json['oneYearPrices'] as List<dynamic>)
            .map((e) => (e as num).toDouble())
            .toList(),
        dividendHistory: (json['dividendHistory'] as List<dynamic>)
            .map((e) => Map<String, String>.from(e as Map))
            .toList(),
      );
}
