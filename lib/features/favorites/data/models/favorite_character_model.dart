import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';

class FavoriteCharacterModel extends Character {
  const FavoriteCharacterModel({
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

  factory FavoriteCharacterModel.fromEntity(Character character) {
    return FavoriteCharacterModel(
      id: character.id,
      name: character.name,
      status: character.status,
      species: character.species,
      type: character.type,
      gender: character.gender,
      imageUrl: character.imageUrl,
      originName: character.originName,
      locationName: character.locationName,
      episodeCount: character.episodeCount,
    );
  }

  factory FavoriteCharacterModel.fromMap(DataMap map) {
    return FavoriteCharacterModel(
      id: (map['id'] as num?)?.toInt() ?? 0,
      name: map['name'] as String? ?? '',
      status: CharacterStatus.values.byName(
        map['status'] as String? ?? CharacterStatus.unknown.name,
      ),
      species: map['species'] as String? ?? '',
      type: map['type'] as String? ?? '',
      gender: CharacterGender.values.byName(
        map['gender'] as String? ?? CharacterGender.unknown.name,
      ),
      imageUrl: map['imageUrl'] as String? ?? '',
      originName: map['originName'] as String? ?? '—',
      locationName: map['locationName'] as String? ?? '—',
      episodeCount: (map['episodeCount'] as num?)?.toInt() ?? 0,
    );
  }

  DataMap toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'status': status.name,
      'species': species,
      'type': type,
      'gender': gender.name,
      'imageUrl': imageUrl,
      'originName': originName,
      'locationName': locationName,
      'episodeCount': episodeCount,
    };
  }
}
