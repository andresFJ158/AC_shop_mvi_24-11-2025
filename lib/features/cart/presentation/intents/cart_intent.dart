import '../../../../core/mvi/intent.dart';
import '../../domain/entities/product.dart';

abstract class CartIntent extends Intent {}

class LoadCartIntent extends CartIntent {}

class AddProductIntent extends CartIntent {
  final Product product;
  AddProductIntent(this.product);
}

class IncreaseQtyIntent extends CartIntent {
  final String productId;
  IncreaseQtyIntent(this.productId);
}

class DecreaseQtyIntent extends CartIntent {
  final String productId;
  DecreaseQtyIntent(this.productId);
}

class RemoveProductIntent extends CartIntent {
  final String productId;
  RemoveProductIntent(this.productId);
}
