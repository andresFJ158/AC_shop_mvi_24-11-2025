import '../entities/product.dart';

abstract class CartRepository {
  Future<List<Product>> getProducts();
  Future<void> updateCart(List<Product> products);
}
