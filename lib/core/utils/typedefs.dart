import 'package:rick_and_morty_clean/core/utils/result.dart';

typedef DataMap = Map<String, dynamic>;

typedef ResultFuture<T> = Future<Result<T>>;

typedef ResultVoid = ResultFuture<void>;
