import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rick_and_morty_clean/core/router/app_router.dart';
import 'package:rick_and_morty_clean/core/theme/app_theme.dart';
import 'package:rick_and_morty_clean/core/theme/theme_mode_provider.dart';

class RickAndMortyApp extends ConsumerWidget {
  const RickAndMortyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(_routerProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: 'Rick & Morty · Clean Architecture',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}

final _routerProvider = Provider((ref) => AppRouter.create());
