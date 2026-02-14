import 'dart:convert';

import 'package:hive/hive.dart';

import '../models/ai_recommendation.dart';
import '../models/stock.dart';
import 'mock_data.dart';

class CacheService {
  CacheService(this._box);

  final Box _box;

  static const _stocksKey = 'stocks_json';
  static const _recommendationKey = 'recommendation_json';

  Future<void> saveStocks(List<Stock> stocks) async {
    final encoded = jsonEncode(stocks.map((e) => e.toJson()).toList());
    await _box.put(_stocksKey, encoded);
  }

  List<Stock> getStocks() {
    final raw = _box.get(_stocksKey);
    if (raw is String && raw.isNotEmpty) {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((e) => Stock.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    }
    return halalStocks;
  }

  Future<void> saveRecommendation(AiRecommendation rec) async {
    await _box.put(_recommendationKey, jsonEncode(rec.toJson()));
  }

  AiRecommendation? getRecommendation() {
    final raw = _box.get(_recommendationKey);
    if (raw is! String || raw.isEmpty) {
      return null;
    }
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return AiRecommendation.fromJson(decoded);
  }
}
