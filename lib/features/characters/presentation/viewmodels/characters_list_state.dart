import 'package:equatable/equatable.dart';
import 'package:rick_and_morty_clean/core/errors/failures.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character_query.dart';

enum CharactersStatus {
  initial,

  loading,

  success,

  empty,

  error,

  offline,
}

enum CharactersSort {
  nameAsc,

  nameDesc,

  episodesDesc;

  String get label => switch (this) {
        CharactersSort.nameAsc => 'Имя · А-Я',
        CharactersSort.nameDesc => 'Имя · Я-А',
        CharactersSort.episodesDesc => 'Эпизоды · ↓',
      };
}

class CharactersListState extends Equatable {
  const CharactersListState({
    this.status = CharactersStatus.initial,
    this.characters = const [],
    this.query = const CharacterQuery(),
    this.sort = CharactersSort.nameAsc,
    this.failure,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
    this.totalCount = 0,
  });

  final CharactersStatus status;

  final List<Character> characters;

  final CharacterQuery query;

  final CharactersSort sort;

  final Failure? failure;

  final bool hasReachedMax;

  final bool isLoadingMore;

  final int totalCount;

  bool get hasActiveFilters =>
      (query.name != null && query.name!.isNotEmpty) ||
      query.status != null ||
      query.gender != null;

  CharactersListState copyWith({
    CharactersStatus? status,
    List<Character>? characters,
    CharacterQuery? query,
    CharactersSort? sort,
    Failure? failure,
    bool clearFailure = false,
    bool? hasReachedMax,
    bool? isLoadingMore,
    int? totalCount,
  }) {
    return CharactersListState(
      status: status ?? this.status,
      characters: characters ?? this.characters,
      query: query ?? this.query,
      sort: sort ?? this.sort,
      failure: clearFailure ? null : (failure ?? this.failure),
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      totalCount: totalCount ?? this.totalCount,
    );
  }

  @override
  List<Object?> get props => [
        status,
        characters,
        query,
        sort,
        failure,
        hasReachedMax,
        isLoadingMore,
        totalCount,
      ];
}
