import 'package:rick_and_morty_clean/core/errors/exceptions.dart';
import 'package:rick_and_morty_clean/core/errors/failures.dart';
import 'package:rick_and_morty_clean/core/utils/app_logger.dart';
import 'package:rick_and_morty_clean/core/utils/result.dart';
import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/favorites/data/datasources/favorites_local_data_source.dart';
import 'package:rick_and_morty_clean/features/favorites/data/models/favorite_character_model.dart';
import 'package:rick_and_morty_clean/features/favorites/domain/repositories/favorites_repository.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  const FavoritesRepositoryImpl(this._localDataSource);

  final FavoritesLocalDataSource _localDataSource;

  @override
  Stream<List<Character>> watchFavorites() {
    return _localDataSource.watch().map(
          (models) => List<Character>.from(models),
        );
  }

  @override
  ResultFuture<List<Character>> getFavorites() async {
    try {
      final models = _localDataSource.getAll();
      return Success(List<Character>.from(models));
    } on CacheException catch (e) {
      return ResultFailure(CacheFailure(e.message));
    } catch (error, stackTrace) {
      AppLogger.error('Ошибка чтения избранного', error, stackTrace);
      return const ResultFailure(UnexpectedFailure());
    }
  }

  @override
  ResultVoid toggleFavorite(Character character) async {
    try {
      if (_localDataSource.contains(character.id)) {
        await _localDataSource.remove(character.id);
      } else {
        await _localDataSource.add(
          FavoriteCharacterModel.fromEntity(character),
        );
      }
      return const Success(null);
    } on CacheException catch (e) {
      return ResultFailure(CacheFailure(e.message));
    } catch (error, stackTrace) {
      AppLogger.error('Ошибка переключения избранного', error, stackTrace);
      return const ResultFailure(UnexpectedFailure());
    }
  }

  @override
  ResultFuture<bool> isFavorite(int id) async {
    try {
      return Success(_localDataSource.contains(id));
    } on CacheException catch (e) {
      return ResultFailure(CacheFailure(e.message));
    }
  }
}
