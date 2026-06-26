import 'package:flutter/material.dart';
import 'package:rick_and_morty_clean/core/theme/app_colors.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';

class CharacterStatusBadge extends StatelessWidget {
  const CharacterStatusBadge({
    required this.status,
    required this.species,
    super.key,
  });

  final CharacterStatus status;

  final String species;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: _color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: _color.withValues(alpha: 0.6), blurRadius: 6),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            '$_label · $species',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Color get _color => switch (status) {
        CharacterStatus.alive => AppColors.statusAlive,
        CharacterStatus.dead => AppColors.statusDead,
        CharacterStatus.unknown => AppColors.statusUnknown,
      };

  String get _label => switch (status) {
        CharacterStatus.alive => 'Жив',
        CharacterStatus.dead => 'Мёртв',
        CharacterStatus.unknown => 'Неизвестно',
      };
}
