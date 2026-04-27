import 'package:dio/dio.dart';
import '../../../../core/config/env_config.dart';
import '../../domain/entities/crop_diagnosis_entity.dart';

abstract class CropAdvisorRemoteDataSource {
  Future<String> analyzeLeafSymptom({
    required CropType crop,
    required String leafCondition,
  });
}

class GeminiCropAdvisorRemoteDataSource implements CropAdvisorRemoteDataSource {
  final Dio _dio;

  GeminiCropAdvisorRemoteDataSource({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: AgriEnvConfig.apiTimeout,
                receiveTimeout: AgriEnvConfig.apiTimeout,
              ),
            );

  @override
  Future<String> analyzeLeafSymptom({
    required CropType crop,
    required String leafCondition,
  }) async {
    if (AgriEnvConfig.geminiApiKey.isEmpty) {
      return _offlineAdvisory(crop, leafCondition);
    }

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        AgriEnvConfig.geminiEndpoint,
        queryParameters: {'key': AgriEnvConfig.geminiApiKey},
        data: {
          'contents': [
            {
              'parts': [
                {'text': 'Give brief preventive advice for ${crop.name} showing $leafCondition.'},
              ],
            },
          ],
        },
      );
      final candidates = response.data?['candidates'] as List<dynamic>?;
      final text = candidates?.first?['content']?['parts']?.first?['text'] as String?;
      return text?.trim().isNotEmpty == true ? text!.trim() : _offlineAdvisory(crop, leafCondition);
    } on DioException {
      return _offlineAdvisory(crop, leafCondition);
    }
  }

  String _offlineAdvisory(CropType crop, String condition) {
    final lower = condition.toLowerCase();
    if (lower.contains('yellow') || lower.contains('chlorosis')) {
      return 'Possible Nitrogen deficiency in ${crop.name}; split top-dress Urea post-irrigation.';
    }
    if (lower.contains('rust') || lower.contains('spot')) {
      return 'Early fungal leaf spotting risk in ${crop.name}; clear excess moisture and apply copper oxychloride.';
    }
    return 'Monitor ${crop.name} moisture balance and inspect underside of leaves within 48h.';
  }
}
