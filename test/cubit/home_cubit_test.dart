import 'package:brain_forge/core/utils/failure/failure.dart';
import 'package:brain_forge/lib/features/home/domain/entities/character_home_entity.dart';
import 'package:brain_forge/lib/features/home/domain/services/home_service.dart';
import 'package:brain_forge/lib/features/home/presnetation/cubit/home_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

class _FakeHomeService implements HomeService {
  _FakeHomeService({required this.pages});

  final Map<int, List<CharacterHomeEntity>> pages;

  @override
  Future<Either<Failure, List<CharacterHomeEntity>>> getHomePage({required int page, String? search}) async {
    final data = pages[page] ?? <CharacterHomeEntity>[];
    return Right(data);
  }
}

void main() {
  group('HomeCubit', () {
    test('loadInitialData emits loaded with page 1', () async {
      final service = _FakeHomeService(
        pages: {
          1: [CharacterHomeEntity(id: 1, name: 'Rick', image: 'rick.png')],
        },
      );
      final cubit = HomeCubit(service);

      await cubit.loadInitialData(isInitial: true);

      final state = cubit.state;
      state.map(
        loading: (_) => fail('expected loaded'),
        failure: (_) => fail('expected loaded'),
        loaded: (s) {
          expect(s.page, 1);
          expect(s.search, '');
          expect(s.characters.length, 1);
          expect(s.characters.first.name, 'Rick');
        },
      );
      await cubit.close();
    });

    test('search resets to page 1 with filtered results', () async {
      final service = _FakeHomeService(
        pages: {
          1: [CharacterHomeEntity(id: 1, name: 'Rick', image: 'rick.png')],
        },
      );
      final cubit = HomeCubit(service);

      await cubit.loadInitialData(isInitial: true);
      await cubit.search('rick');

      final state = cubit.state;
      state.map(
        loading: (_) => fail('expected loaded'),
        failure: (_) => fail('expected loaded'),
        loaded: (s) {
          expect(s.page, 1);
          expect(s.search, 'rick');
          expect(s.characters.length, 1);
        },
      );
      await cubit.close();
    });

    test('loadMore appends next page and increments page', () async {
      final service = _FakeHomeService(
        pages: {
          1: [CharacterHomeEntity(id: 1, name: 'Rick', image: 'rick.png')],
          2: [CharacterHomeEntity(id: 2, name: 'Morty', image: 'morty.png')],
        },
      );
      final cubit = HomeCubit(service);

      await cubit.loadInitialData(isInitial: true);
      await cubit.loadMore();

      final state = cubit.state;
      state.map(
        loading: (_) => fail('expected loaded'),
        failure: (_) => fail('expected loaded'),
        loaded: (s) {
          expect(s.page, 2);
          expect(s.characters.length, 2);
          expect(s.characters.map((e) => e.id), [1, 2]);
          expect(s.isLoadingMore, false);
        },
      );
      await cubit.close();
    });
  });
}
