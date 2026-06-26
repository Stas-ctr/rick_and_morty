import 'package:rick_and_morty_clean/core/errors/failures.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/favorites/domain/usecases/toggle_favorite.dart';

class FavoritesController {
  const FavoritesController(this._toggleFavorite);

  final ToggleFavorite _toggleFavorite;

  Future<Failure?> toggle(Character character) async {
    final result = await _toggleFavorite(character);
    return result.fold((failure) => failure, (_) => null);
  }
}
