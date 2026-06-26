import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';

class CharacterModel extends Character {
  const CharacterModel({
    required super.id,
    required super.name,
    required super.status,
    required super.species,
    required super.type,
    required super.gender,
    required super.imageUrl,
    required super.originName,
    required super.locationName,
    required super.episodeCount,
  });

  factory CharacterModel.fromJson(DataMap json) {
    final origin = json['origin'];
    final location = json['location'];
    final episodes = json['episode'];

    return CharacterModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? 'Без имени',
      status: _parseStatus(json['status'] as String?),
      species: json['species'] as String? ?? 'Неизвестно',
      type: json['type'] as String? ?? '',
      gender: _parseGender(json['gender'] as String?),
      imageUrl: json['image'] as String? ?? '',
      originName: origin is DataMap ? origin['name'] as String? ?? '—' : '—',
      locationName:
          location is DataMap ? location['name'] as String? ?? '—' : '—',
      episodeCount: episodes is List ? episodes.length : 0,
    );
  }

  static CharacterStatus _parseStatus(String? raw) {
    return switch (raw?.toLowerCase()) {
      'alive' => CharacterStatus.alive,
      'dead' => CharacterStatus.dead,
      _ => CharacterStatus.unknown,
    };
  }

  static CharacterGender _parseGender(String? raw) {
    return switch (raw?.toLowerCase()) {
      'male' => CharacterGender.male,
      'female' => CharacterGender.female,
      'genderless' => CharacterGender.genderless,
      _ => CharacterGender.unknown,
    };
  }
}
