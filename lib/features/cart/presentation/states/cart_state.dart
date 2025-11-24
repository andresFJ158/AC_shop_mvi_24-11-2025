import '../../../../core/mvi/state.dart';
import '../../domain/entities/product.dart';

class CartState extends ViewState {
  final List<Product> items;
  final bool loading;
  final double total;

  const CartState({
    required this.items,
    required this.loading,
    required this.total,
  });

  factory CartState.initial() => const CartState(
    items: [],
    loading: false,
    total: 0,
  );

  CartState copyWith({
    List<Product>? items,
    bool? loading,
    double? total,
  }) =>
      CartState(
        items: items ?? this.items,
        loading: loading ?? this.loading,
        total: total ?? this.total,
      );
}
