import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../constants/app_constants.dart';
import 'interceptors/error_interceptor.dart';

part 'dio_client.g.dart';

@riverpod
Dio dioClient(Ref ref) {
  final dio = Dio();
  
  // Base configuration
  dio.options = BaseOptions(
    baseUrl: dotenv.env['POKEAPI_BASE_URL'] ?? 'https://pokeapi.co/api/v2/',
    connectTimeout: AppConstants.httpTimeout,
    receiveTimeout: AppConstants.httpTimeout,
    sendTimeout: AppConstants.httpTimeout,
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
  );

  // Add interceptors
  dio.interceptors.addAll([
    TalkerDioLogger(
      settings: const TalkerDioLoggerSettings(
        printRequestHeaders: true,
        printResponseHeaders: false,
        printResponseMessage: true,
      ),
    ),
    ErrorInterceptor(),
  ]);

  return dio;
}
