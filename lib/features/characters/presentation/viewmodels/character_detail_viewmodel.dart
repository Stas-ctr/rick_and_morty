import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty_clean/core/errors/failures.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/domain/usecases/get_character_detail.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/viewmodels/character_detail_state.dart';

class CharacterDetailViewModel extends StateNotifier<CharacterDetailState> {
  CharacterDetailViewModel({
    required GetCharacterDetail getCharacterDetail,
    required Character initialCharacter,
  })  : _getCharacterDetail = getCharacterDetail,
        super(CharacterDetailState.initial(initialCharacter)) {
    load();
  }

  final GetCharacterDetail _getCharacterDetail;

  Future<void> load() async {
    final id = state.character?.id;
    if (id == null) return;

    state = state.copyWith(status: CharacterDetailStatus.loading);
    final result = await _getCharacterDetail(id);

    result.fold(
      (failure) => state = state.copyWith(
        status: failure is NetworkFailure
            ? CharacterDetailStatus.offline
            : CharacterDetailStatus.error,
        failure: failure,
      ),
      (character) => state = state.copyWith(
        status: CharacterDetailStatus.success,
        character: character,
      ),
    );
  }
}
