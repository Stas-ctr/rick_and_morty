import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/providers/character_providers.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/viewmodels/character_detail_state.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/widgets/character_status_badge.dart';
import 'package:rick_and_morty_clean/features/favorites/presentation/widgets/favorite_icon_button.dart';

class CharacterDetailPage extends ConsumerWidget {
  const CharacterDetailPage({required this.initialCharacter, super.key});

  final Character initialCharacter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state =
        ref.watch(characterDetailViewModelProvider(initialCharacter));
    final notifier =
        ref.read(characterDetailViewModelProvider(initialCharacter).notifier);
    final character = state.character ?? initialCharacter;
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            actions: [FavoriteIconButton(character: character, size: 26)],
            flexibleSpace: FlexibleSpaceBar(
              background: _HeroImage(character: character),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    character.name,
                    style: theme.textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  CharacterStatusBadge(
                    status: character.status,
                    species: character.species,
                  ),
                  if (state.status == CharacterDetailStatus.loading)
                    const Padding(
                      padding: EdgeInsets.only(top: 16),
                      child: LinearProgressIndicator(),
                    ),
                  if (state.status == CharacterDetailStatus.offline ||
                      state.status == CharacterDetailStatus.error)
                    _InlineError(
                      message: state.failure?.message ??
                          'Не удалось обновить данные',
                      onRetry: notifier.load,
                    ),
                  const SizedBox(height: 20),
                  Text(
                    'Информация',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _InfoTile(
                    icon: Icons.science_outlined,
                    label: 'Вид',
                    value: character.species,
                  ),
                  _InfoTile(
                    icon: Icons.transgender_outlined,
                    label: 'Пол',
                    value: _genderLabel(character.gender),
                  ),
                  if (character.type.isNotEmpty)
                    _InfoTile(
                      icon: Icons.category_outlined,
                      label: 'Тип',
                      value: character.type,
                    ),
                  _InfoTile(
                    icon: Icons.public_outlined,
                    label: 'Происхождение',
                    value: character.originName,
                  ),
                  _InfoTile(
                    icon: Icons.location_on_outlined,
                    label: 'Местоположение',
                    value: character.locationName,
                  ),
                  _InfoTile(
                    icon: Icons.movie_outlined,
                    label: 'Эпизодов',
                    value: character.episodeCount.toString(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _genderLabel(CharacterGender gender) => switch (gender) {
        CharacterGender.male => 'Мужской',
        CharacterGender.female => 'Женский',
        CharacterGender.genderless => 'Бесполый',
        CharacterGender.unknown => 'Неизвестно',
      };
}

class _HeroImage extends StatelessWidget {
  const _HeroImage({required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'character-image-${character.id}',
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl: character.imageUrl,
            fit: BoxFit.cover,
            errorWidget: (context, url, error) =>
                const ColoredBox(color: Colors.black26),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.35),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.15),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: theme.colorScheme.onPrimaryContainer),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: theme.textTheme.bodyLarge
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InlineError extends StatelessWidget {
  const _InlineError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded,
              color: theme.colorScheme.onErrorContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: theme.colorScheme.onErrorContainer),
            ),
          ),
          TextButton(onPressed: onRetry, child: const Text('Повторить')),
        ],
      ),
    );
  }
}
