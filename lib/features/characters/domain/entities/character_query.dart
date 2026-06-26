import 'package:equatable/equatable.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';

class CharacterQuery extends Equatable {
  const CharacterQuery({
    this.page = 1,
    this.name,
    this.status,
    this.gender,
  });

  final int page;

  final String? name;

  final CharacterStatus? status;

  final CharacterGender? gender;

  CharacterQuery copyWith({
    int? page,
    String? name,
    bool resetName = false,
    CharacterStatus? status,
    bool resetStatus = false,
    CharacterGender? gender,
    bool resetGender = false,
  }) {
    return CharacterQuery(
      page: page ?? this.page,
      name: resetName ? null : (name ?? this.name),
      status: resetStatus ? null : (status ?? this.status),
      gender: resetGender ? null : (gender ?? this.gender),
    );
  }

  @override
  List<Object?> get props => [page, name, status, gender];
}
