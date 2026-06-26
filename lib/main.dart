import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:rick_and_morty_clean/app.dart';
import 'package:rick_and_morty_clean/core/config/app_constants.dart';
import 'package:rick_and_morty_clean/core/di/core_providers.dart';
import 'package:rick_and_morty_clean/core/utils/app_logger.dart';
import 'package:rick_and_morty_clean/core/utils/typedefs.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  final favoritesBox = await Hive.openBox<DataMap>(AppConstants.favoritesBox);
  AppLogger.info('Hive инициализирован, открыт бокс «${AppConstants.favoritesBox}»');

  runApp(
    ProviderScope(
      overrides: [
        favoritesBoxProvider.overrideWithValue(favoritesBox),
      ],
      child: const RickAndMortyApp(),
    ),
  );
}
