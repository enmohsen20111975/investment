import 'package:dio/dio.dart';

import '../models/ai_recommendation.dart';
import '../models/user_profile.dart';

class ApiService {
  ApiService(this._dio);

  final Dio _dio;

  Future<AiRecommendation> getRecommendation(UserProfile profile) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        'https://example.com/mock-ai',
        data: profile.toJson(),
      );
      final data = response.data;
      if (data != null) {
        return AiRecommendation.fromJson(data);
      }
    } catch (_) {
      // Keep fallback path for MVP reliability.
    }

    await Future<void>.delayed(const Duration(milliseconds: 600));
    return AiRecommendation(
      allocation: const {'ETEL': 50, 'ABUK': 30, 'JUFO': 20},
      note: profile.risk == 'high'
          ? 'Higher volatility tilt while staying Shariah-focused.'
          : 'Balanced Shariah-focused allocation based on your profile.',
      egx30: 31250,
      inflation: 24.0,
    );
  }
}
