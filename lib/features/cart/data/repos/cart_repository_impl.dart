import '../../domain/entities/product.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/product_local_datasource.dart';
import '../models/product_model.dart';

class CartRepositoryImpl implements CartRepository {
  final ProductLocalDataSource datasource;

  CartRepositoryImpl(this.datasource);

  @override
  Future<List<Product>> getProducts() async {
    return datasource.loadCart();
  }

  @override
  Future<void> updateCart(List<Product> products) async {
    final list = products.map((e) => ProductModel(
        id: e.id, name: e.name, price: e.price, qty: e.qty
    )).toList();

    await datasource.saveCart(list);
  }
}
