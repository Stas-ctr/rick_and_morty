import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/providers/character_providers.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/viewmodels/characters_list_state.dart';

class CharactersFilterBar extends ConsumerWidget {
  const CharactersFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(charactersListViewModelProvider);
    final notifier = ref.read(charactersListViewModelProvider.notifier);
    final query = state.query;

    return SizedBox(
      height: 44,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          if (state.hasActiveFilters)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ActionChip(
                avatar: const Icon(Icons.close, size: 16),
                label: const Text('Сбросить'),
                onPressed: notifier.clearFilters,
              ),
            ),
          ...CharacterStatus.values.map(
            (status) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(_statusLabel(status)),
                selected: query.status == status,
                onSelected: (selected) => notifier.applyFilters(
                  status: selected ? status : null,
                  gender: query.gender,
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          _GenderMenu(
            selected: query.gender,
            onSelected: (gender) => notifier.applyFilters(
              status: query.status,
              gender: gender,
            ),
          ),
        ],
      ),
    );
  }

  String _statusLabel(CharacterStatus status) => switch (status) {
        CharacterStatus.alive => 'Жив',
        CharacterStatus.dead => 'Мёртв',
        CharacterStatus.unknown => 'Неизвестно',
      };
}

class _GenderMenu extends StatelessWidget {
  const _GenderMenu({required this.selected, required this.onSelected});

  final CharacterGender? selected;
  final ValueChanged<CharacterGender?> onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<CharacterGender?>(
      tooltip: 'Пол',
      onSelected: onSelected,
      itemBuilder: (context) => [
        const PopupMenuItem<CharacterGender?>(
          child: Text('Любой пол'),
        ),
        ...CharacterGender.values.map(
          (gender) => PopupMenuItem<CharacterGender?>(
            value: gender,
            child: Text(_genderLabel(gender)),
          ),
        ),
      ],
      child: Chip(
        avatar: const Icon(Icons.wc_rounded, size: 16),
        label: Text(selected == null ? 'Пол' : _genderLabel(selected!)),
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
