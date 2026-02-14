import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/ai_recommendation.dart';
import '../models/stock.dart';
import '../models/user_profile.dart';
import '../services/api_service.dart';
import '../services/cache_service.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio(BaseOptions(connectTimeout: const Duration(seconds: 3)));
});

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService(ref.read(dioProvider));
});

final cacheServiceProvider = Provider<CacheService>((ref) {
  return CacheService(Hive.box('cache'));
});

final userProfileProvider = StateProvider<UserProfile?>((ref) => null);
final recommendationProvider = StateProvider<AiRecommendation?>((ref) {
  return ref.read(cacheServiceProvider).getRecommendation();
});
final premiumProvider = StateProvider<bool>((ref) => false);

final stocksProvider = StateProvider<List<Stock>>((ref) {
  final cache = ref.read(cacheServiceProvider);
  final stocks = cache.getStocks();
  Future<void>(() => cache.saveStocks(stocks));
  return stocks;
});
