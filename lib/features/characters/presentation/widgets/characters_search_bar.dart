import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty_clean/core/config/app_constants.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/providers/character_providers.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/viewmodels/characters_list_state.dart';

class CharactersSearchBar extends ConsumerStatefulWidget {
  const CharactersSearchBar({super.key});

  @override
  ConsumerState<CharactersSearchBar> createState() =>
      _CharactersSearchBarState();
}

class _CharactersSearchBarState extends ConsumerState<CharactersSearchBar> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(AppConstants.searchDebounce, () {
      ref.read(charactersListViewModelProvider.notifier).search(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final sort = ref.watch(
      charactersListViewModelProvider.select((state) => state.sort),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              onChanged: _onChanged,
              decoration: InputDecoration(
                hintText: 'Поиск по имени…',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _controller.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _controller.clear();
                          _onChanged('');
                          setState(() {});
                        },
                      ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          _SortButton(current: sort),
        ],
      ),
    );
  }
}

class _SortButton extends ConsumerWidget {
  const _SortButton({required this.current});

  final CharactersSort current;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<CharactersSort>(
      tooltip: 'Сортировка',
      icon: const Icon(Icons.sort_rounded),
      initialValue: current,
      onSelected: (value) =>
          ref.read(charactersListViewModelProvider.notifier).changeSort(value),
      itemBuilder: (context) => CharactersSort.values
          .map(
            (sort) => PopupMenuItem<CharactersSort>(
              value: sort,
              child: Row(
                children: [
                  Icon(
                    sort == current
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    size: 18,
                  ),
                  const SizedBox(width: 10),
                  Text(sort.label),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
