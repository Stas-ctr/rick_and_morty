abstract final class ApiConfig {
  static const String baseUrl = 'https://rickandmortyapi.com/api';

  static const String charactersEndpoint = '/character';

  static const Duration connectTimeout = Duration(seconds: 15);

  static const Duration receiveTimeout = Duration(seconds: 15);

  static const Duration sendTimeout = Duration(seconds: 15);

  static String characterById(int id) => '$charactersEndpoint/$id';
}
