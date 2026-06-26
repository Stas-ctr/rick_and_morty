import 'package:flutter_test/flutter_test.dart';
import 'package:rick_and_morty_clean/core/errors/failures.dart';
import 'package:rick_and_morty_clean/core/utils/result.dart';

void main() {
  group('Success', () {
    const result = Success<int>(42);

    test('isSuccess истинно, isFailure ложно', () {
      expect(result.isSuccess, isTrue);
      expect(result.isFailure, isFalse);
    });

    test('fold вызывает ветку onSuccess', () {
      final value = result.fold((_) => -1, (data) => data * 2);
      expect(value, 84);
    });

    test('dataOrNull возвращает данные, failureOrNull — null', () {
      expect(result.dataOrNull, 42);
      expect(result.failureOrNull, isNull);
    });
  });

  group('ResultFailure', () {
    const result = ResultFailure<int>(ServerFailure('error'));

    test('isFailure истинно, isSuccess ложно', () {
      expect(result.isFailure, isTrue);
      expect(result.isSuccess, isFalse);
    });

    test('fold вызывает ветку onFailure', () {
      final value = result.fold((failure) => failure.message, (data) => 'ok');
      expect(value, 'error');
    });

    test('failureOrNull возвращает ошибку, dataOrNull — null', () {
      expect(result.failureOrNull, isA<ServerFailure>());
      expect(result.dataOrNull, isNull);
    });
  });
}
