import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty_clean/core/di/core_providers.dart';
import 'package:rick_and_morty_clean/features/characters/data/datasources/character_remote_data_source.dart';
import 'package:rick_and_morty_clean/features/characters/data/repositories/character_repository_impl.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/domain/repositories/character_repository.dart';
import 'package:rick_and_morty_clean/features/characters/domain/usecases/get_character_detail.dart';
import 'package:rick_and_morty_clean/features/characters/domain/usecases/get_characters.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/viewmodels/character_detail_state.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/viewmodels/character_detail_viewmodel.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/viewmodels/characters_list_state.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/viewmodels/characters_list_viewmodel.dart';


final characterRemoteDataSourceProvider =
    Provider<CharacterRemoteDataSource>((ref) {
  return CharacterRemoteDataSourceImpl(ref.watch(dioProvider));
});

final characterRepositoryProvider = Provider<CharacterRepository>((ref) {
  return CharacterRepositoryImpl(
    remoteDataSource: ref.watch(characterRemoteDataSourceProvider),
    networkInfo: ref.watch(networkInfoProvider),
  );
});

final getCharactersProvider = Provider<GetCharacters>((ref) {
  return GetCharacters(ref.watch(characterRepositoryProvider));
});

final getCharacterDetailProvider = Provider<GetCharacterDetail>((ref) {
  return GetCharacterDetail(ref.watch(characterRepositoryProvider));
});

final charactersListViewModelProvider =
    StateNotifierProvider<CharactersListViewModel, CharactersListState>((ref) {
  return CharactersListViewModel(ref.watch(getCharactersProvider));
});

final characterDetailViewModelProvider = StateNotifierProvider.autoDispose
    .family<CharacterDetailViewModel, CharacterDetailState, Character>(
  (ref, character) {
    return CharacterDetailViewModel(
      getCharacterDetail: ref.watch(getCharacterDetailProvider),
      initialCharacter: character,
    );
  },
);
