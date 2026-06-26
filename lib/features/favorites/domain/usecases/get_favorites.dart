import 'package:rick_and_morty_clean/core/usecases/usecase.dart';
import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/favorites/domain/repositories/favorites_repository.dart';

class GetFavorites implements UseCaseNoParams<List<Character>> {
  const GetFavorites(this._repository);

  final FavoritesRepository _repository;

  @override
  ResultFuture<List<Character>> call() => _repository.getFavorites();
}
