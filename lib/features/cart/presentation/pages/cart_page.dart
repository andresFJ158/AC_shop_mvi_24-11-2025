import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/product.dart';
import '../intents/cart_intent.dart';
import '../view_model/cart_view_model.dart';
import '../states/cart_state.dart';


class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CartViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text("Carrito de Compras MVI")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          viewModel.dispatch(AddProductIntent(
            Product(
              id: DateTime.now().toString(),
              name: "Producto",
              price: 10,
              qty: 1,
            ),
          ));
        },
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<CartState>(
        stream: viewModel.state,
        builder: (context, snapshot) {
          final state = snapshot.data ?? CartState.initial();

          if (state.loading && state.items.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: state.items.length,
                  itemBuilder: (context, i) {
                    final item = state.items[i];

                    return ListTile(
                      title: Text(item.name),
                      subtitle: Text("Precio: \$${item.price}"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () => viewModel.dispatch(DecreaseQtyIntent(item.id)),
                            icon: const Icon(Icons.remove),
                          ),
                          Text("${item.qty}"),
                          IconButton(
                            onPressed: () => viewModel.dispatch(IncreaseQtyIntent(item.id)),
                            icon: const Icon(Icons.add),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => viewModel.dispatch(RemoveProductIntent(item.id)),
                          )
                        ],
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(20),
                child: Text(
                  "Total: \$${state.total}",
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
