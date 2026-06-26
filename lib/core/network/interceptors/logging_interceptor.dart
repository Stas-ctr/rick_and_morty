import 'package:dio/dio.dart';
import 'package:rick_and_morty_clean/core/utils/app_logger.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.info(
      '➡️ ${options.method} ${options.uri}\n'
      'query: ${options.queryParameters}',
    );
    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    AppLogger.debug(
      '✅ ${response.statusCode} ${response.requestOptions.uri}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.error(
      '⛔ ${err.requestOptions.method} ${err.requestOptions.uri}\n'
      'type: ${err.type}, status: ${err.response?.statusCode}',
      err,
      err.stackTrace,
    );
    handler.next(err);
  }
}
