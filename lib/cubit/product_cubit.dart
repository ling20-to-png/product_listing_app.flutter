import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/product.dart';
import '../repositories/product_repository.dart';

class ProductCubit extends Cubit<List<Product>> {
  final ProductRepository _repository;

  ProductCubit(this._repository) : super([]);

  Future<void> loadProducts() async {
    try {
      final products = await _repository.loadProducts();
      emit(products);
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }

  Future<void> addProduct(String name, String description, double price) async {
    try {
      final newProduct =
          Product.create(name: name, description: description, price: price);
      final updatedProducts = [...state, newProduct];
      await _repository.saveProducts(updatedProducts);
      emit(updatedProducts);
    } catch (e) {
      throw Exception('Failed to add product: $e');
    }
  }

  Future<void> updateProduct(Product updatedProduct) async {
    try {
      final updatedProducts = state
          .map((product) =>
              product.id == updatedProduct.id ? updatedProduct : product)
          .toList();
      await _repository.saveProducts(updatedProducts);
      emit(updatedProducts);
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }

  Future<void> deleteProduct(String productId) async {
    try {
      final updatedProducts =
          state.where((product) => product.id != productId).toList();
      await _repository.saveProducts(updatedProducts);
      emit(updatedProducts);
    } catch (e) {
      throw Exception('Failed to delete product: $e');
    }
  }

  Future<void> toggleProductStock(String productId) async {
    try {
      final product = state.firstWhere((product) => product.id == productId);
      final updatedProduct = product.copyWith(inStock: !product.inStock);
      await updateProduct(updatedProduct);
    } catch (e) {
      throw Exception('Failed to toggle product stock: $e');
    }
  }
}
