import 'package:brain_forge/core/bloc/signal/cubit/signal_cubit.dart';
import 'package:brain_forge/core/gen/translations.g.dart';
import 'package:brain_forge/lib/features/character/domain/entities/character_entity.dart';
import 'package:brain_forge/lib/features/character/domain/service/character_service.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'character_cubit.freezed.dart';

@injectable
class CharacterCubit extends SignalCubit<CharacterState, CharacterSignal> {
  CharacterCubit(this._characterService) : super(CharacterState.loading());

  final CharacterService _characterService;

  Future<void> init(int id) async {
    emit(CharacterState.loading());
    final result = await _characterService.getCharacter(id);
    result.fold(
      (failure) => emit(CharacterState.error(failure.message ?? l18n.errors.failedToGetCharacter)),
      (success) => emit(CharacterState.loaded(character: success)),
    );
  }

  void goBack() {
    emitSignal(CharacterSignal.goBack());
  }
}

@freezed
class CharacterState with _$CharacterState {
  const factory CharacterState.loading() = _Loading;
  const factory CharacterState.loaded({required CharacterEntity character}) = _Loaded;
  const factory CharacterState.error(String message) = _Error;
}

@freezed
class CharacterSignal with _$CharacterSignal {
  const factory CharacterSignal.goBack() = _GoBack;
}
