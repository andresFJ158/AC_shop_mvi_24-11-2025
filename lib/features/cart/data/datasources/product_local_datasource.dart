import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/product_model.dart';

class ProductLocalDataSource {
  static const key = "CART_DATA";

  Future<List<ProductModel>> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(key);
    if (jsonStr == null) return [];
    final list = jsonDecode(jsonStr) as List;
    return list.map((e) => ProductModel.fromJson(e)).toList();
  }

  Future<void> saveCart(List<ProductModel> list) async {
    final prefs = await SharedPreferences.getInstance();
    final json = list.map((e) => e.toJson()).toList();
    await prefs.setString(key, jsonEncode(json));
  }
}
