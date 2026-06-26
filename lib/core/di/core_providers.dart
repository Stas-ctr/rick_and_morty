import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:rick_and_morty_clean/core/network/dio_client.dart';
import 'package:rick_and_morty_clean/core/network/network_info.dart';
import 'package:rick_and_morty_clean/core/utils/typedefs.dart';


final dioProvider = Provider<Dio>((ref) {
  final dio = DioClient.create();
  ref.onDispose(dio.close);
  return dio;
});

final connectivityProvider = Provider<Connectivity>((ref) => Connectivity());

final networkInfoProvider = Provider<NetworkInfo>(
  (ref) => NetworkInfoImpl(ref.watch(connectivityProvider)),
);

final favoritesBoxProvider = Provider<Box<DataMap>>((ref) {
  throw UnimplementedError(
    'favoritesBoxProvider должен быть переопределён в main() '
    'после открытия Hive-бокса.',
  );
});
