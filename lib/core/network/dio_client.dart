import 'package:dio/dio.dart';
import 'package:rick_and_morty_clean/core/config/api_config.dart';
import 'package:rick_and_morty_clean/core/network/interceptors/error_interceptor.dart';
import 'package:rick_and_morty_clean/core/network/interceptors/logging_interceptor.dart';

abstract final class DioClient {
  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: ApiConfig.connectTimeout,
        receiveTimeout: ApiConfig.receiveTimeout,
        sendTimeout: ApiConfig.sendTimeout,
        responseType: ResponseType.json,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.addAll([
      LoggingInterceptor(),
      ErrorInterceptor(),
    ]);

    return dio;
  }
}
