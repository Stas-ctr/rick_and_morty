import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character_query.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/characters_page.dart';

abstract interface class CharacterRepository {
  ResultFuture<CharactersPage> getCharacters(CharacterQuery query);

  ResultFuture<Character> getCharacterById(int id);
}
