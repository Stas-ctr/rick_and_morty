import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/characters/data/models/character_model.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/characters_page.dart';

class CharactersPageModel extends CharactersPage {
  const CharactersPageModel({
    required super.characters,
    required super.hasNextPage,
    required super.totalCount,
  });

  factory CharactersPageModel.fromJson(DataMap json) {
    final info = json['info'] as DataMap? ?? const {};
    final results = json['results'] as List<dynamic>? ?? const [];

    return CharactersPageModel(
      characters: results
          .whereType<DataMap>()
          .map(CharacterModel.fromJson)
          .toList(growable: false),
      hasNextPage: info['next'] != null,
      totalCount: (info['count'] as num?)?.toInt() ?? results.length,
    );
  }
}
