import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rick_and_morty_clean/core/router/app_routes.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/pages/character_detail_page.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/pages/characters_list_page.dart';
import 'package:rick_and_morty_clean/features/favorites/presentation/pages/favorites_page.dart';
import 'package:rick_and_morty_clean/shared/widgets/home_shell.dart';

abstract final class AppRouter {
  static final GlobalKey<NavigatorState> _rootKey =
      GlobalKey<NavigatorState>(debugLabel: 'root');

  static GoRouter create() {
    return GoRouter(
      navigatorKey: _rootKey,
      initialLocation: AppRoutes.characters,
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) =>
              HomeShell(navigationShell: navigationShell),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.characters,
                  name: AppRoutes.charactersName,
                  builder: (context, state) => const CharactersListPage(),
                  routes: [
                    GoRoute(
                      path: AppRoutes.characterDetail,
                      name: AppRoutes.characterDetailName,
                      parentNavigatorKey: _rootKey,
                      builder: (context, state) {
                        final character = state.extra as Character?;
                        final id =
                            int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
                        return CharacterDetailPage(
                          initialCharacter:
                              character ?? _placeholderCharacter(id),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: AppRoutes.favorites,
                  name: AppRoutes.favoritesName,
                  builder: (context, state) => const FavoritesPage(),
                ),
              ],
            ),
          ],
        ),
      ],
      errorBuilder: (context, state) => Scaffold(
        appBar: AppBar(title: const Text('Ошибка навигации')),
        body: Center(child: Text(state.error?.toString() ?? 'Маршрут не найден')),
      ),
    );
  }

  static Character _placeholderCharacter(int id) {
    return Character(
      id: id,
      name: 'Загрузка…',
      status: CharacterStatus.unknown,
      species: '',
      type: '',
      gender: CharacterGender.unknown,
      imageUrl: '',
      originName: '—',
      locationName: '—',
      episodeCount: 0,
    );
  }
}
