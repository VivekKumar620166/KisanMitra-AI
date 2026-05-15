import 'package:dio/dio.dart';

import '../../../../core/config/env_config.dart';
import '../../domain/entities/outbox_entry.dart';
import '../../domain/outbox_sender.dart';

class DioOutboxSender implements OutboxSender {
  final Dio _dio;

  DioOutboxSender({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: AgriEnvConfig.apiTimeout,
                receiveTimeout: AgriEnvConfig.apiTimeout,
              ),
            );

  @override
  Future<bool> send(OutboxEntry entry) async {
    final endpoint = AgriEnvConfig.syncEndpoint;
    if (endpoint.isEmpty) return false;

    try {
      final response = await _dio.post<dynamic>(
        endpoint,
        options: Options(headers: {'Idempotency-Key': entry.idempotencyKey}),
        data: {'kind': entry.kind.name, 'payload': entry.payloadJson},
      );
      final code = response.statusCode ?? 0;
      return code >= 200 && code < 300;
    } on DioException {
      return false;
    }
  }
}
