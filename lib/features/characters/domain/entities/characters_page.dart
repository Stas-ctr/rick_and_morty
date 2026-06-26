import 'package:equatable/equatable.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';

class CharactersPage extends Equatable {
  const CharactersPage({
    required this.characters,
    required this.hasNextPage,
    required this.totalCount,
  });

  final List<Character> characters;

  final bool hasNextPage;

  final int totalCount;

  @override
  List<Object?> get props => [characters, hasNextPage, totalCount];
}
