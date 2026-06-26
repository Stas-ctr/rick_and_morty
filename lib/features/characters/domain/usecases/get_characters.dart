import 'package:rick_and_morty_clean/core/usecases/usecase.dart';
import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character_query.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/characters_page.dart';
import 'package:rick_and_morty_clean/features/characters/domain/repositories/character_repository.dart';

class GetCharacters implements UseCase<CharactersPage, CharacterQuery> {
  const GetCharacters(this._repository);

  final CharacterRepository _repository;

  @override
  ResultFuture<CharactersPage> call(CharacterQuery params) {
    return _repository.getCharacters(params);
  }
}
