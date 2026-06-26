import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';

abstract interface class FavoritesRepository {
  Stream<List<Character>> watchFavorites();

  ResultFuture<List<Character>> getFavorites();

  ResultVoid toggleFavorite(Character character);

  ResultFuture<bool> isFavorite(int id);
}
