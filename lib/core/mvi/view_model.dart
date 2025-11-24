import 'dart:async';

import 'package:shop/core/mvi/state.dart';

import 'intent.dart';

abstract class ViewModel<I extends Intent, S extends ViewState> {
  final _stateController = StreamController<S>.broadcast();
  late S _currentState;

  ViewModel(S initialState) {
    _currentState = initialState;
    _stateController.add(initialState);
  }

  Stream<S> get state => _stateController.stream;
  S get currentState => _currentState;

  void dispatch(I intent) {
    final newState = onIntent(intent);
    _emit(newState);
  }

  void _emit(S newState) {
    _currentState = newState;
    _stateController.add(newState);
  }

  S onIntent(I intent);

  void emitState(S state) => _emit(state);

  void dispose() {
    _stateController.close();
  }
}
