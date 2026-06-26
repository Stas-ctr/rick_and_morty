import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/favorites/domain/repositories/favorites_repository.dart';

class WatchFavorites {
  const WatchFavorites(this._repository);

  final FavoritesRepository _repository;

  Stream<List<Character>> call() => _repository.watchFavorites();
}
