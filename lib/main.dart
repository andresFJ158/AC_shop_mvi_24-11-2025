import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/cart/data/datasources/product_local_datasource.dart';
import 'features/cart/data/repos/cart_repository_impl.dart';
import 'features/cart/presentation/view_model/cart_view_model.dart';
import 'features/cart/presentation/intents/cart_intent.dart';
import 'features/cart/presentation/pages/cart_page.dart';

void main() {
  final datasource = ProductLocalDataSource();
  final repo = CartRepositoryImpl(datasource);
  final viewModel = CartViewModel(repo);

  runApp(
    MultiProvider(
      providers: [
        Provider<CartViewModel>.value(value: viewModel),
      ],
      child: const MyApp(),
    ),
  );

  viewModel.dispatch(LoadCartIntent());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: CartPage(),
    );
  }
}
