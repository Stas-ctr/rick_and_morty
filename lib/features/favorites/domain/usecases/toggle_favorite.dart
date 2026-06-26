import 'package:rick_and_morty_clean/core/usecases/usecase.dart';
import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/favorites/domain/repositories/favorites_repository.dart';

class ToggleFavorite implements UseCase<void, Character> {
  const ToggleFavorite(this._repository);

  final FavoritesRepository _repository;

  @override
  ResultVoid call(Character params) => _repository.toggleFavorite(params);
}
