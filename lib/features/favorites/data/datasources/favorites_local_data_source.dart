import 'package:hive/hive.dart';
import 'package:rick_and_morty_clean/core/errors/exceptions.dart';
import 'package:rick_and_morty_clean/core/utils/typedefs.dart';
import 'package:rick_and_morty_clean/features/favorites/data/models/favorite_character_model.dart';

abstract interface class FavoritesLocalDataSource {
  Stream<List<FavoriteCharacterModel>> watch();

  List<FavoriteCharacterModel> getAll();

  Future<void> add(FavoriteCharacterModel model);

  Future<void> remove(int id);

  bool contains(int id);
}

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  const FavoritesLocalDataSourceImpl(this._box);

  final Box<DataMap> _box;

  @override
  Stream<List<FavoriteCharacterModel>> watch() async* {
    yield getAll();
    yield* _box.watch().map((_) => getAll());
  }

  @override
  List<FavoriteCharacterModel> getAll() {
    try {
      return _box.values
          .map((raw) => FavoriteCharacterModel.fromMap(_normalize(raw)))
          .toList(growable: false);
    } catch (error) {
      throw CacheException('Не удалось прочитать избранное: $error');
    }
  }

  @override
  Future<void> add(FavoriteCharacterModel model) async {
    try {
      await _box.put(model.id.toString(), model.toMap());
    } catch (error) {
      throw CacheException('Не удалось сохранить в избранное: $error');
    }
  }

  @override
  Future<void> remove(int id) async {
    try {
      await _box.delete(id.toString());
    } catch (error) {
      throw CacheException('Не удалось удалить из избранного: $error');
    }
  }

  @override
  bool contains(int id) => _box.containsKey(id.toString());

  DataMap _normalize(Object? raw) {
    if (raw is DataMap) return raw;
    if (raw is Map) return raw.map((k, v) => MapEntry(k.toString(), v));
    throw const CacheException('Повреждённая запись избранного');
  }
}
