import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';

class ProductRepository {
  static const String _storageKey = 'products';

  Future<List<Product>> loadProducts() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final productsJson = prefs.getString(_storageKey);

      if (productsJson == null) return [];

      final List<dynamic> productsList = json.decode(productsJson);
      return productsList
          .map((productJson) => Product.fromJson(productJson))
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> saveProducts(List<Product> products) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final productsJson =
          json.encode(products.map((product) => product.toJson()).toList());
      await prefs.setString(_storageKey, productsJson);
    } catch (e) {
      throw Exception('Failed to save products: $e');
    }
  }
}
