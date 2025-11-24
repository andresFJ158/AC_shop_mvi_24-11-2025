import '../../../../core/mvi/view_model.dart';
import '../intents/cart_intent.dart';
import '../reducers/cart_reducer.dart';
import '../states/cart_state.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/cart_repository.dart';

class CartViewModel extends ViewModel<CartIntent, CartState> {
  final CartRepository repo;
  final reducer = CartReducer();

  CartViewModel(this.repo) : super(CartState.initial());

  @override
  CartState onIntent(CartIntent intent) {
    final newState = reducer.reduce(currentState, intent);
    _handleIntent(intent);
    return newState;
  }

  Future<void> _handleIntent(CartIntent intent) async {
    try {
      if (intent is LoadCartIntent) {
        final list = await repo.getProducts();
        _updateState(list);
      } else {
        final items = [...currentState.items];

        if (intent is AddProductIntent) {
          final existing = items.indexWhere((e) => e.id == intent.product.id);
          if (existing == -1) {
            items.add(intent.product);
          }
        } else if (intent is IncreaseQtyIntent) {
          final i = items.indexWhere((e) => e.id == intent.productId);
          items[i] = items[i].copyWith(qty: items[i].qty + 1);
        } else if (intent is DecreaseQtyIntent) {
          final i = items.indexWhere((e) => e.id == intent.productId);
          if (items[i].qty > 1) {
            items[i] = items[i].copyWith(qty: items[i].qty - 1);
          }
        } else if (intent is RemoveProductIntent) {
          items.removeWhere((e) => e.id == intent.productId);
        }

        await repo.updateCart(items);
        _updateState(items);
      }
    } catch (_) {}
  }

  void _updateState(List<Product> list) {
    final total = list.fold(0.0, (p, c) => p + (c.price * c.qty));
    emitState(currentState.copyWith(
      items: list,
      loading: false,
      total: total,
    ));
  }
}
