import 'package:dio/dio.dart';
import 'package:rick_and_morty_clean/core/config/api_config.dart';
import 'package:rick_and_morty_clean/core/errors/exceptions.dart';
import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/characters/data/models/character_model.dart';
import 'package:rick_and_morty_clean/features/characters/data/models/characters_page_model.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character_query.dart';

abstract interface class CharacterRemoteDataSource {
  Future<CharactersPageModel> getCharacters(CharacterQuery query);

  Future<CharacterModel> getCharacterById(int id);
}

class CharacterRemoteDataSourceImpl implements CharacterRemoteDataSource {
  const CharacterRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<CharactersPageModel> getCharacters(CharacterQuery query) async {
    try {
      final response = await _dio.get<DataMap>(
        ApiConfig.charactersEndpoint,
        queryParameters: _buildQueryParameters(query),
      );
      return CharactersPageModel.fromJson(response.data ?? const {});
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) {
        return const CharactersPageModel(
          characters: [],
          hasNextPage: false,
          totalCount: 0,
        );
      }
      throw _mapDioException(error);
    }
  }

  @override
  Future<CharacterModel> getCharacterById(int id) async {
    try {
      final response = await _dio.get<DataMap>(ApiConfig.characterById(id));
      return CharacterModel.fromJson(response.data ?? const {});
    } on DioException catch (error) {
      throw _mapDioException(error);
    }
  }

  DataMap _buildQueryParameters(CharacterQuery query) {
    return <String, dynamic>{
      'page': query.page,
      if (query.name != null && query.name!.trim().isNotEmpty)
        'name': query.name!.trim(),
      if (query.status != null) 'status': _statusToApi(query.status!),
      if (query.gender != null) 'gender': _genderToApi(query.gender!),
    };
  }

  AppException _mapDioException(DioException error) {
    final mapped = error.error;
    if (mapped is AppException) return mapped;
    return ServerException(
      error.message ?? 'Сбой сетевого запроса',
      statusCode: error.response?.statusCode,
    );
  }

  String _statusToApi(CharacterStatus status) => switch (status) {
        CharacterStatus.alive => 'alive',
        CharacterStatus.dead => 'dead',
        CharacterStatus.unknown => 'unknown',
      };

  String _genderToApi(CharacterGender gender) => switch (gender) {
        CharacterGender.male => 'male',
        CharacterGender.female => 'female',
        CharacterGender.genderless => 'genderless',
        CharacterGender.unknown => 'unknown',
      };
}
