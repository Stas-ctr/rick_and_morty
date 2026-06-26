import 'package:equatable/equatable.dart';

enum CharacterStatus {
  alive,

  dead,

  unknown,
}

enum CharacterGender {
  male,

  female,

  genderless,

  unknown,
}

class Character extends Equatable {
  const Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.imageUrl,
    required this.originName,
    required this.locationName,
    required this.episodeCount,
  });

  final int id;

  final String name;

  final CharacterStatus status;

  final String species;

  final String type;

  final CharacterGender gender;

  final String imageUrl;

  final String originName;

  final String locationName;

  final int episodeCount;

  @override
  List<Object?> get props => [
        id,
        name,
        status,
        species,
        type,
        gender,
        imageUrl,
        originName,
        locationName,
        episodeCount,
      ];
}
