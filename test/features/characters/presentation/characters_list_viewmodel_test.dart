import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rick_and_morty_clean/core/errors/failures.dart';
import 'package:rick_and_morty_clean/core/utils/result.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/character_query.dart';
import 'package:rick_and_morty_clean/features/characters/domain/entities/characters_page.dart';
import 'package:rick_and_morty_clean/features/characters/domain/usecases/get_characters.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/viewmodels/characters_list_state.dart';
import 'package:rick_and_morty_clean/features/characters/presentation/viewmodels/characters_list_viewmodel.dart';

class _MockGetCharacters extends Mock implements GetCharacters {}

void main() {
  late CharactersListViewModel viewModel;
  late _MockGetCharacters getCharacters;

  Character makeCharacter(int id, String name, {int episodes = 1}) => Character(
        id: id,
        name: name,
        status: CharacterStatus.alive,
        species: 'Human',
        type: '',
        gender: CharacterGender.male,
        imageUrl: '',
        originName: '—',
        locationName: '—',
        episodeCount: episodes,
      );

  setUpAll(() => registerFallbackValue(const CharacterQuery()));

  setUp(() {
    getCharacters = _MockGetCharacters();
    viewModel = CharactersListViewModel(getCharacters);
  });

  group('loadInitial', () {
    test('переходит в success при непустых данных', () async {
      when(() => getCharacters(any())).thenAnswer(
        (_) async => Success(
          CharactersPage(
            characters: [makeCharacter(1, 'Rick')],
            hasNextPage: true,
            totalCount: 2,
          ),
        ),
      );

      await viewModel.loadInitial();

      expect(viewModel.state.status, CharactersStatus.success);
      expect(viewModel.state.characters, hasLength(1));
      expect(viewModel.state.hasReachedMax, isFalse);
    });

    test('переходит в empty при пустом списке', () async {
      when(() => getCharacters(any())).thenAnswer(
        (_) async => const Success(
          CharactersPage(characters: [], hasNextPage: false, totalCount: 0),
        ),
      );

      await viewModel.loadInitial();

      expect(viewModel.state.status, CharactersStatus.empty);
    });

    test('переходит в offline при NetworkFailure', () async {
      when(() => getCharacters(any()))
          .thenAnswer((_) async => const ResultFailure(NetworkFailure()));

      await viewModel.loadInitial();

      expect(viewModel.state.status, CharactersStatus.offline);
      expect(viewModel.state.failure, isA<NetworkFailure>());
    });

    test('переходит в error при ServerFailure', () async {
      when(() => getCharacters(any()))
          .thenAnswer((_) async => const ResultFailure(ServerFailure('500')));

      await viewModel.loadInitial();

      expect(viewModel.state.status, CharactersStatus.error);
    });
  });

  group('loadMore', () {
    test('добавляет следующую страницу к существующему списку', () async {
      when(() => getCharacters(any())).thenAnswer(
        (_) async => Success(
          CharactersPage(
            characters: [makeCharacter(1, 'Rick')],
            hasNextPage: true,
            totalCount: 2,
          ),
        ),
      );
      await viewModel.loadInitial();

      when(() => getCharacters(any())).thenAnswer(
        (_) async => Success(
          CharactersPage(
            characters: [makeCharacter(2, 'Summer')],
            hasNextPage: false,
            totalCount: 2,
          ),
        ),
      );
      await viewModel.loadMore();

      expect(viewModel.state.characters, hasLength(2));
      expect(viewModel.state.hasReachedMax, isTrue);
      expect(viewModel.state.isLoadingMore, isFalse);
    });

    test('игнорирует loadMore при достигнутом конце списка', () async {
      when(() => getCharacters(any())).thenAnswer(
        (_) async => Success(
          CharactersPage(
            characters: [makeCharacter(1, 'Rick')],
            hasNextPage: false,
            totalCount: 1,
          ),
        ),
      );
      await viewModel.loadInitial();
      clearInteractions(getCharacters);

      await viewModel.loadMore();

      verifyNever(() => getCharacters(any()));
    });
  });

  group('changeSort', () {
    test('сортирует текущий список по имени по убыванию', () async {
      when(() => getCharacters(any())).thenAnswer(
        (_) async => Success(
          CharactersPage(
            characters: [makeCharacter(1, 'Beth'), makeCharacter(2, 'Anna')],
            hasNextPage: false,
            totalCount: 2,
          ),
        ),
      );
      await viewModel.loadInitial();

      viewModel.changeSort(CharactersSort.nameDesc);

      expect(viewModel.state.characters.first.name, 'Beth');
      expect(viewModel.state.characters.last.name, 'Anna');
    });
  });
}
