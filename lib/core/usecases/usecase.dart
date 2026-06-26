import 'package:equatable/equatable.dart';
import 'package:rick_and_morty_clean/core/utils/typedefs.dart';

abstract interface class UseCase<Type, Params> {
  ResultFuture<Type> call(Params params);
}

abstract interface class UseCaseNoParams<Type> {
  ResultFuture<Type> call();
}

class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
