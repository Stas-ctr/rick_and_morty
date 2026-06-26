import 'package:equatable/equatable.dart';
import 'package:rick_and_morty_clean/core/errors/failures.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';

enum CharacterDetailStatus {
  loading,

  success,

  error,

  offline,
}

class CharacterDetailState extends Equatable {
  const CharacterDetailState({
    required this.status,
    this.character,
    this.failure,
  });

  const CharacterDetailState.initial(Character this.character)
    : status = CharacterDetailStatus.loading,
      failure = null;

  final CharacterDetailStatus status;

  final Character? character;

  final Failure? failure;

  CharacterDetailState copyWith({
    CharacterDetailStatus? status,
    Character? character,
    Failure? failure,
  }) {
    return CharacterDetailState(
      status: status ?? this.status,
      character: character ?? this.character,
      failure: failure ?? this.failure,
    );
  }

  @override
  List<Object?> get props => [status, character, failure];
}
