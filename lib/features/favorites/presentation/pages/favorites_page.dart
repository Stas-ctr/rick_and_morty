import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rick_and_morty_clean/core/router/app_routes.dart';
import 'package:rick_and_morty_clean/core/widgets/state_views.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/widgets/character_card.dart';
import 'package:rick_and_morty_clean/features/favorites/presentation/providers/favorites_providers.dart';

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesAsync = ref.watch(favoritesStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Избранное')),
      body: favoritesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => ErrorStateView(
          message: 'Не удалось загрузить избранное',
          onRetry: () => ref.invalidate(favoritesStreamProvider),
        ),
        data: (favorites) {
          if (favorites.isEmpty) {
            return const EmptyStateView(
              title: 'Список пуст',
              message:
                  'Добавляйте персонажей в избранное, нажимая на «сердечко».',
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
            itemCount: favorites.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final character = favorites[index];
              return CharacterCard(
                character: character,
                onTap: () => _openDetail(context, character),
              );
            },
          );
        },
      ),
    );
  }

  void _openDetail(BuildContext context, Character character) {
    context.pushNamed(
      AppRoutes.characterDetailName,
      pathParameters: {'id': character.id.toString()},
      extra: character,
    );
  }
}
