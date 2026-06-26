import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rick_and_morty_clean/core/router/app_routes.dart';
import 'package:rick_and_morty_clean/core/widgets/state_views.dart';
import 'package:rick_and_morty_clean/core/widgets/theme_toggle_button.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/providers/character_providers.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/viewmodels/characters_list_state.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/viewmodels/characters_list_viewmodel.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/widgets/character_card.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/widgets/character_card_shimmer.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/widgets/characters_filter_bar.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/widgets/characters_search_bar.dart';

class CharactersListPage extends ConsumerStatefulWidget {
  const CharactersListPage({super.key});

  @override
  ConsumerState<CharactersListPage> createState() => _CharactersListPageState();
}

class _CharactersListPageState extends ConsumerState<CharactersListPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(charactersListViewModelProvider.notifier).loadInitial();
    });
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 320) {
      ref.read(charactersListViewModelProvider.notifier).loadMore();
    }
  }

  void _openDetail(Character character) {
    context.pushNamed(
      AppRoutes.characterDetailName,
      pathParameters: {'id': character.id.toString()},
      extra: character,
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(charactersListViewModelProvider);
    final notifier = ref.read(charactersListViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Персонажи'),
        actions: const [ThemeToggleButton()],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(116),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CharactersSearchBar(),
              CharactersFilterBar(),
              SizedBox(height: 6),
            ],
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: notifier.refresh,
        child: _buildBody(state, notifier),
      ),
    );
  }

  Widget _buildBody(
    CharactersListState state,
    CharactersListViewModel notifier,
  ) {
    return switch (state.status) {
      CharactersStatus.initial ||
      CharactersStatus.loading => const CharactersListShimmer(),
      CharactersStatus.offline => _ScrollableState(
        child: OfflineStateView(onRetry: notifier.retry),
      ),
      CharactersStatus.error => _ScrollableState(
        child: ErrorStateView(
          message: state.failure?.message ?? 'Неизвестная ошибка',
          onRetry: notifier.retry,
        ),
      ),
      CharactersStatus.empty => _ScrollableState(
        child: EmptyStateView(
          onAction: state.hasActiveFilters ? notifier.clearFilters : null,
          actionLabel: state.hasActiveFilters ? 'Сбросить фильтры' : null,
        ),
      ),
      CharactersStatus.success => _buildList(state),
    };
  }

  Widget _buildList(CharactersListState state) {
    return ListView.separated(
      controller: _scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
      itemCount: state.characters.length + (state.hasReachedMax ? 0 : 1),
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        if (index >= state.characters.length) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        final character = state.characters[index];
        return CharacterCard(
          character: character,
          onTap: () => _openDetail(character),
        );
      },
    );
  }
}

class _ScrollableState extends StatelessWidget {
  const _ScrollableState({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: child,
          ),
        );
      },
    );
  }
}
