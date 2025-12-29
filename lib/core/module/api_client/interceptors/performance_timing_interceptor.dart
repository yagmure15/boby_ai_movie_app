import 'package:boby_ai_movie_app/core/logger/log_it.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Interceptor to measure and log the performance of HTTP requests
/// This helps identify bottlenecks in the request/response cycle
class PerformanceTimingInterceptor extends Interceptor {
  final Map<String, _RequestTiming> _timings = {};

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final requestId = _generateRequestId(options);
    _timings[requestId] = _RequestTiming(
      requestStartTime: DateTime.now(),
      method: options.method,
      path: options.path,
    );

    if (kDebugMode) {
      logger.info('🚀 [PERF] Starting ${options.method} ${options.path}');
    }

    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    final requestId = _generateRequestId(response.requestOptions);
    final timing = _timings[requestId];

    if (timing != null) {
      timing.responseEndTime = DateTime.now();
      final totalDuration = timing.responseEndTime!.difference(timing.requestStartTime).inMilliseconds;

      if (kDebugMode) {
        logger.info(
          '✅ [PERF] ${timing.method} ${timing.path}\n'
          '   Total: ${totalDuration}ms\n'
          '   Status: ${response.statusCode}',
        );
      }

      _timings.remove(requestId);
    }

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final requestId = _generateRequestId(err.requestOptions);
    final timing = _timings[requestId];

    if (timing != null) {
      timing.responseEndTime = DateTime.now();
      final totalDuration = timing.responseEndTime!.difference(timing.requestStartTime).inMilliseconds;

      if (kDebugMode) {
        logger.error(
          '❌ [PERF] ${timing.method} ${timing.path}\n'
          '   Total: ${totalDuration}ms\n'
          '   Error: ${err.type}\n'
          '   Status: ${err.response?.statusCode}',
        );
      }

      _timings.remove(requestId);
    }

    handler.next(err);
  }

  String _generateRequestId(RequestOptions options) {
    return '${options.method}_${options.path}_${options.hashCode}';
  }
}

class _RequestTiming {
  _RequestTiming({
    required this.requestStartTime,
    required this.method,
    required this.path,
  });

  final DateTime requestStartTime;
  DateTime? responseEndTime;
  final String method;
  final String path;
}
