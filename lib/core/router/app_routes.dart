abstract final class AppRoutes {
  static const String shell = '/';

  static const String characters = '/characters';

  static const String charactersName = 'characters';

  static const String characterDetail = 'detail/:id';

  static const String characterDetailName = 'character-detail';

  static const String favorites = '/favorites';

  static const String favoritesName = 'favorites';

  static String detailPath(int id) => '$characters/detail/$id';
}
