import 'package:rick_and_morty_clean/core/usecases/usecase.dart';
import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/domain/repositories/character_repository.dart';

class GetCharacterDetail implements UseCase<Character, int> {
  const GetCharacterDetail(this._repository);

  final CharacterRepository _repository;

  @override
  ResultFuture<Character> call(int params) {
    return _repository.getCharacterById(params);
  }
}
