class Product {
  final String id;
  final String name;
  final double price;
  final int qty;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.qty,
  });

  Product copyWith({int? qty}) {
    return Product(
      id: id,
      name: name,
      price: price,
      qty: qty ?? this.qty,
    );
  }
}
