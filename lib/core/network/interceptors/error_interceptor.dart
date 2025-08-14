import 'package:dio/dio.dart';
import 'package:talker/talker.dart';

import '../../errors/failures.dart';

class ErrorInterceptor extends Interceptor {
  final Talker _talker = Talker();

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _talker.error('API Error: ${err.message}');
    
    final failure = _mapDioExceptionToFailure(err);
    
    // Create a custom DioException with our failure
    final customError = DioException(
      requestOptions: err.requestOptions,
      error: failure,
      type: err.type,
      response: err.response,
    );

    handler.next(customError);
  }

  Failure _mapDioExceptionToFailure(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const Failure.network(
          message: 'Connection timeout. Please check your internet connection.',
        );
      
      case DioExceptionType.badResponse:
        final statusCode = exception.response?.statusCode;
        if (statusCode != null) {
          if (statusCode >= 500) {
            return Failure.server(
              message: 'Server error occurred. Please try again later.',
              statusCode: statusCode,
            );
          } else if (statusCode == 404) {
            return const Failure.server(
              message: 'Pokémon not found.',
              statusCode: 404,
            );
          } else {
            return Failure.server(
              message: 'Request failed with status: $statusCode',
              statusCode: statusCode,
            );
          }
        }
        return const Failure.server(message: 'Unknown server error occurred.');
      
      case DioExceptionType.cancel:
        return const Failure.network(message: 'Request was cancelled.');
      
      case DioExceptionType.connectionError:
        return const Failure.network(
          message: 'No internet connection. Please check your network settings.',
        );
      
      case DioExceptionType.badCertificate:
        return const Failure.network(
          message: 'Certificate error. Please try again.',
        );
      
      case DioExceptionType.unknown:
        return Failure.unknown(
          message: exception.message ?? 'An unexpected error occurred.',
        );
    }
  }
}
