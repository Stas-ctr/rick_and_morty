import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rick_and_morty_clean/core/errors/failures.dart';
import 'package:rick_and_morty_clean/core/utils/result.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character_query.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/characters_page.dart';
import 'package:rick_and_morty_clean/features/characters/domain/repositories/character_repository.dart';
import 'package:rick_and_morty_clean/features/characters/domain/usecases/get_characters.dart';

import '../../../helpers/test_fixtures.dart';

class _MockCharacterRepository extends Mock implements CharacterRepository {}

void main() {
  late GetCharacters useCase;
  late _MockCharacterRepository repository;

  const query = CharacterQuery(page: 1);
  final page = const CharactersPage(
    characters: [TestFixtures.character],
    hasNextPage: true,
    totalCount: 826,
  );

  setUpAll(() => registerFallbackValue(const CharacterQuery()));

  setUp(() {
    repository = _MockCharacterRepository();
    useCase = GetCharacters(repository);
  });

  test('делегирует вызов репозиторию и возвращает его результат', () async {
    when(
      () => repository.getCharacters(any()),
    ).thenAnswer((_) async => Success(page));

    final result = await useCase(query);

    expect(result.dataOrNull, page);
    verify(() => repository.getCharacters(query)).called(1);
  });

  test('пробрасывает доменную ошибку без изменений', () async {
    when(
      () => repository.getCharacters(any()),
    ).thenAnswer((_) async => const ResultFailure(ServerFailure('fail')));

    final result = await useCase(query);

    expect(result.failureOrNull, isA<ServerFailure>());
  });
}
