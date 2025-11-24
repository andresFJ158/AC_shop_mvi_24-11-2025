import '../entities/product.dart';
import '../repositories/cart_repository.dart';

class UpdateCart {
  final CartRepository repository;

  UpdateCart(this.repository);

  Future<void> call(List<Product> products) async {
    await repository.updateCart(products);
  }
}