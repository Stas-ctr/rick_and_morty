import 'package:dio/dio.dart';
import 'package:rick_and_morty_clean/core/errors/exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final AppException exception = switch (err.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        const NetworkException('Превышено время ожидания ответа сервера'),
      DioExceptionType.connectionError =>
        const NetworkException('Не удалось установить соединение с сервером'),
      DioExceptionType.badResponse => ServerException(
          _messageForStatus(err.response?.statusCode),
          statusCode: err.response?.statusCode,
        ),
      DioExceptionType.cancel =>
        const ServerException('Запрос был отменён'),
      DioExceptionType.badCertificate =>
        const ServerException('Недействительный сертификат безопасности'),
      DioExceptionType.unknown => err.error is AppException
          ? err.error! as AppException
          : const NetworkException('Неизвестная сетевая ошибка'),
    };

    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: exception,
        response: err.response,
        type: err.type,
      ),
    );
  }

  String _messageForStatus(int? statusCode) {
    return switch (statusCode) {
      400 => 'Некорректный запрос',
      401 => 'Требуется авторизация',
      403 => 'Доступ запрещён',
      404 => 'Запрашиваемые данные не найдены',
      429 => 'Слишком много запросов, попробуйте позже',
      int code when code >= 500 => 'Сервер временно недоступен',
      _ => 'Ошибка сервера (код $statusCode)',
    };
  }
}
