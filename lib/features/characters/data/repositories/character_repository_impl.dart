import 'package:rick_and_morty_clean/core/errors/exceptions.dart';
import 'package:rick_and_morty_clean/core/errors/failures.dart';
import 'package:rick_and_morty_clean/core/network/network_info.dart';
import 'package:rick_and_morty_clean/core/utils/app_logger.dart';
import 'package:rick_and_morty_clean/core/utils/result.dart';
import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/characters/data/datasources/character_remote_data_source.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character_query.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/characters_page.dart';
import 'package:rick_and_morty_clean/features/characters/domain/repositories/character_repository.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  const CharacterRepositoryImpl({
    required CharacterRemoteDataSource remoteDataSource,
    required NetworkInfo networkInfo,
  })  : _remoteDataSource = remoteDataSource,
        _networkInfo = networkInfo;

  final CharacterRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  @override
  ResultFuture<CharactersPage> getCharacters(CharacterQuery query) {
    return _guard(() => _remoteDataSource.getCharacters(query));
  }

  @override
  ResultFuture<Character> getCharacterById(int id) {
    return _guard(() => _remoteDataSource.getCharacterById(id));
  }

  ResultFuture<T> _guard<T>(Future<T> Function() action) async {
    if (!await _networkInfo.isConnected) {
      return const ResultFailure(NetworkFailure());
    }
    try {
      final data = await action();
      return Success(data);
    } on NetworkException catch (e) {
      return ResultFailure(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return ResultFailure(ServerFailure(e.message, statusCode: e.statusCode));
    } on CacheException catch (e) {
      return ResultFailure(CacheFailure(e.message));
    } catch (error, stackTrace) {
      AppLogger.error('Необработанная ошибка репозитория', error, stackTrace);
      return const ResultFailure(UnexpectedFailure());
    }
  }
}
