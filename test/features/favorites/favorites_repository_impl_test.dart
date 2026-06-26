import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rick_and_morty_clean/core/errors/exceptions.dart';
import 'package:rick_and_morty_clean/core/errors/failures.dart';
import 'package:rick_and_morty_clean/features/favorites/data/datasources/favorites_local_data_source.dart';
import 'package:rick_and_morty_clean/features/favorites/data/models/favorite_character_model.dart';
import 'package:rick_and_morty_clean/features/favorites/data/repositories/favorites_repository_impl.dart';

import '../../helpers/test_fixtures.dart';

class _MockLocalDataSource extends Mock implements FavoritesLocalDataSource {}

void main() {
  late FavoritesRepositoryImpl repository;
  late _MockLocalDataSource localDataSource;

  setUpAll(() {
    registerFallbackValue(
      FavoriteCharacterModel.fromEntity(TestFixtures.character),
    );
  });

  setUp(() {
    localDataSource = _MockLocalDataSource();
    repository = FavoritesRepositoryImpl(localDataSource);
  });

  group('toggleFavorite', () {
    test('добавляет персонажа, если его ещё нет в избранном', () async {
      when(() => localDataSource.contains(1)).thenReturn(false);
      when(() => localDataSource.add(any())).thenAnswer((_) async {});

      final result = await repository.toggleFavorite(TestFixtures.character);

      expect(result.isSuccess, isTrue);
      verify(() => localDataSource.add(any())).called(1);
      verifyNever(() => localDataSource.remove(any()));
    });

    test('удаляет персонажа, если он уже в избранном', () async {
      when(() => localDataSource.contains(1)).thenReturn(true);
      when(() => localDataSource.remove(1)).thenAnswer((_) async {});

      final result = await repository.toggleFavorite(TestFixtures.character);

      expect(result.isSuccess, isTrue);
      verify(() => localDataSource.remove(1)).called(1);
      verifyNever(() => localDataSource.add(any()));
    });

    test('возвращает CacheFailure при исключении хранилища', () async {
      when(() => localDataSource.contains(1)).thenReturn(false);
      when(() => localDataSource.add(any()))
          .thenThrow(const CacheException('disk full'));

      final result = await repository.toggleFavorite(TestFixtures.character);

      expect(result.failureOrNull, isA<CacheFailure>());
    });
  });

  group('getFavorites', () {
    test('возвращает список доменных сущностей', () async {
      when(() => localDataSource.getAll()).thenReturn([
        FavoriteCharacterModel.fromEntity(TestFixtures.character),
      ]);

      final result = await repository.getFavorites();

      expect(result.dataOrNull, hasLength(1));
      expect(result.dataOrNull?.first.name, 'Rick Sanchez');
    });
  });
}
