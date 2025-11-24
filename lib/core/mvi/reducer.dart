import 'package:shop/core/mvi/state.dart';

import 'intent.dart';

abstract class Reducer<I extends Intent, S extends ViewState> {
  S reduce(S currentState, I intent);
}
