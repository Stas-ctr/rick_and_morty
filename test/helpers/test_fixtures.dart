import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';

abstract final class TestFixtures {
  static DataMap get characterJson => <String, dynamic>{
        'id': 1,
        'name': 'Rick Sanchez',
        'status': 'Alive',
        'species': 'Human',
        'type': '',
        'gender': 'Male',
        'origin': {'name': 'Earth (C-137)', 'url': 'https://x/1'},
        'location': {'name': 'Citadel of Ricks', 'url': 'https://x/3'},
        'image': 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
        'episode': ['e1', 'e2', 'e3'],
        'url': 'https://rickandmortyapi.com/api/character/1',
        'created': '2017-11-04T18:48:46.250Z',
      };

  static DataMap get pageJson => <String, dynamic>{
        'info': {
          'count': 826,
          'pages': 42,
          'next': 'https://rickandmortyapi.com/api/character?page=2',
          'prev': null,
        },
        'results': [
          characterJson,
          {
            ...characterJson,
            'id': 2,
            'name': 'Morty Smith',
            'status': 'Alive',
          },
        ],
      };

  static DataMap get lastPageJson => <String, dynamic>{
        'info': {'count': 1, 'pages': 1, 'next': null, 'prev': null},
        'results': [characterJson],
      };

  static const Character character = Character(
    id: 1,
    name: 'Rick Sanchez',
    status: CharacterStatus.alive,
    species: 'Human',
    type: '',
    gender: CharacterGender.male,
    imageUrl: 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
    originName: 'Earth (C-137)',
    locationName: 'Citadel of Ricks',
    episodeCount: 3,
  );
}
