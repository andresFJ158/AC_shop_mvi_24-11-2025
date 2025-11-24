import '../../../../core/mvi/reducer.dart';
import '../intents/cart_intent.dart';
import '../states/cart_state.dart';

class CartReducer extends Reducer<CartIntent, CartState> {
  @override
  CartState reduce(CartState state, CartIntent intent) {
    return state.copyWith(loading: true);
  }
}
