import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty_clean/core/errors/failures.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character_query.dart';
import 'package:rick_and_morty_clean/features/characters/domain/usecases/get_characters.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/viewmodels/characters_list_state.dart';

class CharactersListViewModel extends StateNotifier<CharactersListState> {
  CharactersListViewModel(this._getCharacters)
      : super(const CharactersListState());

  final GetCharacters _getCharacters;

  Future<void> loadInitial() async {
    if (state.status == CharactersStatus.success) return;
    await _fetchFirstPage(state.query.copyWith(page: 1));
  }

  Future<void> refresh() async {
    await _fetchFirstPage(state.query.copyWith(page: 1), isRefresh: true);
  }

  Future<void> retry() async {
    await _fetchFirstPage(state.query.copyWith(page: 1));
  }

  Future<void> search(String name) async {
    final trimmed = name.trim();
    final newQuery = state.query.copyWith(
      page: 1,
      name: trimmed.isEmpty ? null : trimmed,
      resetName: trimmed.isEmpty,
    );
    await _fetchFirstPage(newQuery);
  }

  Future<void> applyFilters({
    CharacterStatus? status,
    CharacterGender? gender,
  }) async {
    final newQuery = state.query.copyWith(
      page: 1,
      status: status,
      resetStatus: status == null,
      gender: gender,
      resetGender: gender == null,
    );
    await _fetchFirstPage(newQuery);
  }

  Future<void> clearFilters() async {
    await _fetchFirstPage(const CharacterQuery(page: 1));
  }

  void changeSort(CharactersSort sort) {
    state = state.copyWith(
      sort: sort,
      characters: _sorted(state.characters, sort),
    );
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore ||
        state.hasReachedMax ||
        state.status != CharactersStatus.success) {
      return;
    }

    state = state.copyWith(isLoadingMore: true);
    final nextQuery = state.query.copyWith(page: state.query.page + 1);
    final result = await _getCharacters(nextQuery);

    result.fold(
      (failure) {
        state = state.copyWith(isLoadingMore: false);
      },
      (page) {
        final merged = [...state.characters, ...page.characters];
        state = state.copyWith(
          query: nextQuery,
          characters: _sorted(merged, state.sort),
          hasReachedMax: !page.hasNextPage,
          isLoadingMore: false,
          totalCount: page.totalCount,
        );
      },
    );
  }

  Future<void> _fetchFirstPage(
    CharacterQuery query, {
    bool isRefresh = false,
  }) async {
    if (!isRefresh) {
      state = state.copyWith(
        status: CharactersStatus.loading,
        clearFailure: true,
      );
    }

    final result = await _getCharacters(query);

    result.fold(
      (failure) => _emitFailure(failure, query),
      (page) {
        if (page.characters.isEmpty) {
          state = state.copyWith(
            status: CharactersStatus.empty,
            characters: const [],
            query: query,
            hasReachedMax: true,
            totalCount: 0,
            clearFailure: true,
          );
        } else {
          state = state.copyWith(
            status: CharactersStatus.success,
            characters: _sorted(page.characters, state.sort),
            query: query,
            hasReachedMax: !page.hasNextPage,
            totalCount: page.totalCount,
            clearFailure: true,
          );
        }
      },
    );
  }

  void _emitFailure(Failure failure, CharacterQuery query) {
    state = state.copyWith(
      status: failure is NetworkFailure
          ? CharactersStatus.offline
          : CharactersStatus.error,
      failure: failure,
      query: query,
    );
  }

  List<Character> _sorted(List<Character> source, CharactersSort sort) {
    final copy = [...source];
    switch (sort) {
      case CharactersSort.nameAsc:
        copy.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      case CharactersSort.nameDesc:
        copy.sort((a, b) => b.name.toLowerCase().compareTo(a.name.toLowerCase()));
      case CharactersSort.episodesDesc:
        copy.sort((a, b) => b.episodeCount.compareTo(a.episodeCount));
    }
    return copy;
  }
}
