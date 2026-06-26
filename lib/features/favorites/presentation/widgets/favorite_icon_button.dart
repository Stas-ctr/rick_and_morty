import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/favorites/presentation/providers/favorites_providers.dart';

class FavoriteIconButton extends ConsumerWidget {
  const FavoriteIconButton({
    required this.character,
    this.size = 24,
    super.key,
  });

  final Character character;

  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(isFavoriteProvider(character.id));
    final theme = Theme.of(context);

    return IconButton(
      tooltip: isFavorite ? 'Убрать из избранного' : 'В избранное',
      iconSize: size,
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (child, animation) =>
            ScaleTransition(scale: animation, child: child),
        child: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          key: ValueKey(isFavorite),
          color: isFavorite ? theme.colorScheme.error : null,
        ),
      ),
      onPressed: () async {
        final failure =
            await ref.read(favoritesControllerProvider).toggle(character);
        if (failure != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(failure.message)),
          );
        }
      },
    );
  }
}
