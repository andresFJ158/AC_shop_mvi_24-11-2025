import '../entities/product.dart';
import '../repositories/cart_repository.dart';

class GetProducts {
  final CartRepository repository;

  GetProducts(this.repository);

  Future<List<Product>> call() async {
    return await repository.getProducts();
  }
}
