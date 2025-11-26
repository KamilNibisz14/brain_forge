import 'dart:async';

import 'package:brain_forge/core/utils/failure/failure.dart';
import 'package:brain_forge/lib/features/home/domain/entities/character_home_entity.dart';
import 'package:brain_forge/lib/features/home/domain/services/home_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
part 'home_cubit.freezed.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._homeService) : super(const HomeState.loading());

  final HomeService _homeService;

  final _searchController = BehaviorSubject<String>();

  StreamSubscription? _searchSubscription;

  Future<void> init() async {
    loadInitialData(isInitial: true);
    _searchSubscription = _searchController.stream.debounceTime(const Duration(milliseconds: 500)).listen((query) {
      if (query.isNotEmpty) {
        search(query);
      } else {
        loadInitialData(isInitial: false);
      }
    });
  }

  Future<void> loadInitialData({required bool isInitial}) async {
    if (isInitial) {
      emit(HomeState.loading());
    }
    final result = await _homeService.getHomePage(page: 1);
    result.fold(
      (failure) => emit(HomeState.failure(failure)),
      (success) => emit(HomeState.loaded(characters: success, page: 1, search: '')),
    );
  }

  Future<void> search(String search) async {
    await state.mapOrNull(
      loaded: (state) async {
        final result = await _homeService.getHomePage(page: 1, search: search);
        result.fold(
          (failure) => emit(HomeState.loaded(characters: [], page: 1, search: search)),
          (success) => emit(HomeState.loaded(characters: success, page: 1, search: search)),
        );
      },
    );
  }

  Future<void> loadMore() async {
    await state.mapOrNull(
      loaded: (state) async {
        if (state.isLoadingMore) return;
        emit(
          HomeState.loaded(characters: state.characters, page: state.page, search: state.search, isLoadingMore: true),
        );
        final result = await _homeService.getHomePage(page: state.page + 1, search: state.search);
        result.fold(
          (failure) => emit(
            HomeState.loaded(
              characters: state.characters,
              page: state.page,
              search: state.search,
              isLoadingMore: false,
            ),
          ),
          (success) => emit(
            HomeState.loaded(
              characters: [...state.characters, ...success],
              page: state.page + 1,
              search: state.search,
              isLoadingMore: false,
            ),
          ),
        );
      },
    );
  }

  Future<void> searchWithDebounce(String query) async {
    _searchController.add(query);
  }

  @override
  Future<void> close() async {
    _searchController.close();
    await _searchSubscription?.cancel();
    return super.close();
  }
}

@freezed
class HomeState with _$HomeState {
  const factory HomeState.loading() = _Loading;
  const factory HomeState.loaded({
    required List<CharacterHomeEntity> characters,
    required int page,
    required String search,
    @Default(false) bool isLoadingMore,
  }) = _Loaded;
  const factory HomeState.failure(Failure failure) = _Failure;
}
