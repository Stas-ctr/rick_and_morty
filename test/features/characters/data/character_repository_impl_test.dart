import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rick_and_morty_clean/core/errors/exceptions.dart';
import 'package:rick_and_morty_clean/core/errors/failures.dart';
import 'package:rick_and_morty_clean/core/network/network_info.dart';
import 'package:rick_and_morty_clean/features/characters/data/datasources/character_remote_data_source.dart';
import 'package:rick_and_morty_clean/features/characters/data/models/character_model.dart';
import 'package:rick_and_morty_clean/features/characters/data/models/characters_page_model.dart';
import 'package:rick_and_morty_clean/features/characters/data/repositories/character_repository_impl.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character_query.dart';

import '../../../helpers/test_fixtures.dart';

class _MockRemoteDataSource extends Mock
    implements CharacterRemoteDataSource {}

class _MockNetworkInfo extends Mock implements NetworkInfo {}

void main() {
  late CharacterRepositoryImpl repository;
  late _MockRemoteDataSource remoteDataSource;
  late _MockNetworkInfo networkInfo;

  const query = CharacterQuery(page: 1);
  final pageModel = CharactersPageModel.fromJson(TestFixtures.pageJson);

  setUpAll(() {
    registerFallbackValue(const CharacterQuery());
  });

  setUp(() {
    remoteDataSource = _MockRemoteDataSource();
    networkInfo = _MockNetworkInfo();
    repository = CharacterRepositoryImpl(
      remoteDataSource: remoteDataSource,
      networkInfo: networkInfo,
    );
  });

  group('getCharacters', () {
    test('возвращает Success с данными при наличии сети', () async {
      when(() => networkInfo.isConnected).thenAnswer((_) async => true);
      when(() => remoteDataSource.getCharacters(any()))
          .thenAnswer((_) async => pageModel);

      final result = await repository.getCharacters(query);

      expect(result.isSuccess, isTrue);
      expect(result.dataOrNull?.characters, hasLength(2));
      verify(() => remoteDataSource.getCharacters(query)).called(1);
    });

    test('возвращает NetworkFailure при отсутствии сети и не зовёт источник',
        () async {
      when(() => networkInfo.isConnected).thenAnswer((_) async => false);

      final result = await repository.getCharacters(query);

      expect(result.failureOrNull, isA<NetworkFailure>());
      verifyNever(() => remoteDataSource.getCharacters(any()));
    });

    test('преобразует ServerException в ServerFailure', () async {
      when(() => networkInfo.isConnected).thenAnswer((_) async => true);
      when(() => remoteDataSource.getCharacters(any()))
          .thenThrow(const ServerException('boom', statusCode: 500));

      final result = await repository.getCharacters(query);

      final failure = result.failureOrNull;
      expect(failure, isA<ServerFailure>());
      expect((failure! as ServerFailure).statusCode, 500);
    });

    test('преобразует NetworkException в NetworkFailure', () async {
      when(() => networkInfo.isConnected).thenAnswer((_) async => true);
      when(() => remoteDataSource.getCharacters(any()))
          .thenThrow(const NetworkException());

      final result = await repository.getCharacters(query);

      expect(result.failureOrNull, isA<NetworkFailure>());
    });

    test('преобразует неизвестную ошибку в UnexpectedFailure', () async {
      when(() => networkInfo.isConnected).thenAnswer((_) async => true);
      when(() => remoteDataSource.getCharacters(any()))
          .thenThrow(Exception('unexpected'));

      final result = await repository.getCharacters(query);

      expect(result.failureOrNull, isA<UnexpectedFailure>());
    });
  });

  group('getCharacterById', () {
    test('возвращает Success с персонажем', () async {
      when(() => networkInfo.isConnected).thenAnswer((_) async => true);
      when(() => remoteDataSource.getCharacterById(any())).thenAnswer(
        (_) async => CharacterModel.fromJson(TestFixtures.characterJson),
      );

      final result = await repository.getCharacterById(1);

      expect(result.isSuccess, isTrue);
      expect(result.dataOrNull?.name, 'Rick Sanchez');
    });
  });
}
