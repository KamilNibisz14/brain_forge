import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';

abstract class SignalCubit<State, Signal> extends Cubit<State> {
  SignalCubit(super.initialState);

  final StreamController<Signal> _signalController = StreamController<Signal>.broadcast();

  Stream<Signal> get signal => _signalController.stream;

  void emitSignal(Signal event) {
    if (!_signalController.isClosed) {
      _signalController.add(event);
    }
  }

  @override
  @mustCallSuper
  Future<void> close() {
    _signalController.close();
    return super.close();
  }
}
