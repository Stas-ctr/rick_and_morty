import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty_clean/core/di/core_providers.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/favorites/data/datasources/favorites_local_data_source.dart';
import 'package:rick_and_morty_clean/features/favorites/data/repositories/favorites_repository_impl.dart';
import 'package:rick_and_morty_clean/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:rick_and_morty_clean/features/favorites/domain/usecases/toggle_favorite.dart';
import 'package:rick_and_morty_clean/features/favorites/domain/usecases/watch_favorites.dart';
import 'package:rick_and_morty_clean/features/favorites/presentation/viewmodels/favorites_controller.dart';


final favoritesLocalDataSourceProvider =
    Provider<FavoritesLocalDataSource>((ref) {
  return FavoritesLocalDataSourceImpl(ref.watch(favoritesBoxProvider));
});

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return FavoritesRepositoryImpl(ref.watch(favoritesLocalDataSourceProvider));
});

final watchFavoritesProvider = Provider<WatchFavorites>((ref) {
  return WatchFavorites(ref.watch(favoritesRepositoryProvider));
});

final toggleFavoriteProvider = Provider<ToggleFavorite>((ref) {
  return ToggleFavorite(ref.watch(favoritesRepositoryProvider));
});

final favoritesStreamProvider = StreamProvider<List<Character>>((ref) {
  return ref.watch(watchFavoritesProvider).call();
});

final isFavoriteProvider = Provider.family<bool, int>((ref, id) {
  final favorites = ref.watch(favoritesStreamProvider).valueOrNull ?? const [];
  return favorites.any((character) => character.id == id);
});

final favoritesControllerProvider = Provider<FavoritesController>((ref) {
  return FavoritesController(ref.watch(toggleFavoriteProvider));
});
