import 'package:boby_ai_movie_app/core/layers/domain/alert/alert_model.dart';
import 'package:boby_ai_movie_app/core/logger/log_it.dart';
import 'package:boby_ai_movie_app/core/module/api_client/exceptions/network_exceptions.dart';
import 'package:boby_ai_movie_app/core/module/data_result.dart';
import 'package:dio/dio.dart';

mixin NetworkHandlerMixin {
  /// Central method wrapping repository functions
  Future<DataResult<T, AlertModel>> safeCall<T>(Future<T> Function() apiCall) async {
    try {
      final result = await apiCall();
      return DataSuccess(result);
    } on UnauthenticatedException catch (e) {
      logger.error('UnauthenticatedException');
      return DataFailure(AlertModel.fromException(e));
    } on UnauthorizedException catch (e) {
      logger.error('UnauthorizedException: ${e.message}');
      return DataFailure(AlertModel.fromString(e.message ?? 'Unauthorized'));
    } on ApiException catch (e) {
      logger.error('ApiException');
      return DataFailure(AlertModel.fromException(e));
    } on TimeoutException catch (_) {
      logger.error('TimeoutException');
      return DataFailure(AlertModel.fromString('Timeout'));
    } on SomethingWentWrongException catch (e) {
      logger.error('SomethingWentWrongException: ${e.errorMessage}');
      final message = e.errorMessage ?? 'Something went wrong';
      return DataFailure(AlertModel.fromString(message));
    } on DioException catch (e) {
      logger.error('DioException: ${e.type}');
      if (e.type == DioExceptionType.cancel) {
        return DataFailure(AlertModel.fromString('Request Cancelled'));
      }
      return DataFailure(AlertModel.fromException(e));
    } catch (e) {
      logger.error('Unexpected Error: $e');
      return DataFailure(AlertModel.fromString('Something went wrong: $e'));
    }
  }
}
