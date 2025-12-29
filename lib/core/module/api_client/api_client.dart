import 'package:boby_ai_movie_app/core/constants/app_constants.dart';
import 'package:boby_ai_movie_app/core/logger/log_it.dart';
import 'package:boby_ai_movie_app/core/module/api_client/interceptors/api_error_interceptor.dart';
import 'package:boby_ai_movie_app/core/module/api_client/interceptors/auth_interceptor.dart';
import 'package:boby_ai_movie_app/core/module/api_client/interceptors/internal_server_error_interceptor.dart';
import 'package:boby_ai_movie_app/core/module/api_client/interceptors/pretty_dio_logger_interceptor.dart';
import 'package:boby_ai_movie_app/core/module/api_client/interceptors/something_went_wrong_interceptor.dart';
import 'package:boby_ai_movie_app/core/module/api_client/interceptors/timeout_interceptor.dart';
import 'package:boby_ai_movie_app/core/module/api_client/interceptors/unauthenticated_interceptor.dart';
import 'package:boby_ai_movie_app/core/utils/app_durations.dart';
import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ApiClient {
  ApiClient() {
    _dio.options.baseUrl = AppConstants.baseUrl;
    _dio.options.contentType = Headers.jsonContentType;
    _dio.options.responseType = ResponseType.json;
    _dio.options.connectTimeout = AppDurations.v300;
    _dio.options.receiveTimeout = AppDurations.v300;
    _dio.options.persistentConnection = true;
    _dio.options.maxRedirects = 3;

    // Add RetryInterceptor
    _dio.interceptors.add(
      RetryInterceptor(
        dio: _dio,
        logPrint: logger.info, // logger from log_it.dart
        retryDelays: const [
          Duration(seconds: 1), // Wait 1 sec for first retry
          Duration(seconds: 2), // Wait 2 sec for second retry
          Duration(seconds: 3), // Wait 3 sec for third retry
        ],
      ),
    );

    _dio.interceptors.add(AuthInterceptor()); // Add AuthInterceptor
    _dio.interceptors.add(UnauthenticatedInterceptor());
    _dio.interceptors.add(TimeoutInterceptor());
    _dio.interceptors.add(SomethingWentWrongInterceptor());
    _dio.interceptors.add(ApiErrorInterceptor());
    _dio.interceptors.add(InternalServerErrorInterceptor());
    _dio.interceptors.add(PrettyDioLoggerInterceptor());
  }

  final Dio _dio = Dio();

  String get baseUrl => _dio.options.baseUrl;

  set baseUrl(String baseUrl) {
    _dio.options.baseUrl = baseUrl;
  }

  Future<Response<T>> post<T>(
    String path,
    dynamic data, {
    Options? options,
    CancelToken? cancelToken,
    Map<String, dynamic>? queryParameters,
  }) => _dio.post<T>(path, data: data, options: options, cancelToken: cancelToken, queryParameters: queryParameters);

  Future<Response<T>> put<T>(String path, dynamic data, {Options? options, CancelToken? cancelToken}) =>
      _dio.put<T>(path, data: data, options: options, cancelToken: cancelToken);

  Future<Response<dynamic>> delete(String path, {dynamic data, CancelToken? cancelToken}) =>
      _dio.delete<dynamic>(path, data: data, cancelToken: cancelToken);

  Future<Response<T>> postFormData<T>(String path, FormData data, {Options? options, CancelToken? cancelToken}) =>
      _dio.post<T>(path, data: data, options: options, cancelToken: cancelToken);

  Future<Response<T>> get<T>(String path, {Map<String, dynamic>? queryParameters, CancelToken? cancelToken}) =>
      _dio.get<T>(path, queryParameters: queryParameters, cancelToken: cancelToken);
}
