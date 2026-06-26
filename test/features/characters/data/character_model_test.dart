import 'package:flutter_test/flutter_test.dart';
import 'package:rick_and_morty_clean/features/characters/data/models/character_model.dart';
import 'package:rick_and_morty_clean/features/characters/data/models/characters_page_model.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';

import '../../../helpers/test_fixtures.dart';

void main() {
  group('CharacterModel.fromJson', () {
    test('корректно разбирает полный JSON персонажа', () {
      final model = CharacterModel.fromJson(TestFixtures.characterJson);

      expect(model.id, 1);
      expect(model.name, 'Rick Sanchez');
      expect(model.status, CharacterStatus.alive);
      expect(model.gender, CharacterGender.male);
      expect(model.originName, 'Earth (C-137)');
      expect(model.locationName, 'Citadel of Ricks');
      expect(model.episodeCount, 3);
    });

    test('является подтипом доменной сущности Character', () {
      final model = CharacterModel.fromJson(TestFixtures.characterJson);
      expect(model, isA<Character>());
    });

    test('подставляет значения по умолчанию при отсутствующих полях', () {
      final model = CharacterModel.fromJson(const {});

      expect(model.id, 0);
      expect(model.name, 'Без имени');
      expect(model.status, CharacterStatus.unknown);
      expect(model.gender, CharacterGender.unknown);
      expect(model.episodeCount, 0);
    });

    test('распознаёт статус "Dead" без учёта регистра', () {
      final json = {...TestFixtures.characterJson, 'status': 'dead'};
      final model = CharacterModel.fromJson(json);
      expect(model.status, CharacterStatus.dead);
    });
  });

  group('CharactersPageModel.fromJson', () {
    test('разбирает список и метаданные пагинации', () {
      final page = CharactersPageModel.fromJson(TestFixtures.pageJson);

      expect(page.characters, hasLength(2));
      expect(page.characters.first.name, 'Rick Sanchez');
      expect(page.hasNextPage, isTrue);
      expect(page.totalCount, 826);
    });

    test('определяет отсутствие следующей страницы по null в info.next', () {
      final page = CharactersPageModel.fromJson(TestFixtures.lastPageJson);
      expect(page.hasNextPage, isFalse);
      expect(page.characters, hasLength(1));
    });
  });
}
