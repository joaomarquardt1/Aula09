import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  final service = ProductService();

  List<Product> get products => _products;

  Future<void> fetchProducts() async {
    _products = await service.fetchProducts();
    notifyListeners();
  }

  Future<void> deleteProduct(int id) async {
    await service.deleteProduct(id);
    await fetchProducts();
  }

  void toggleFavorite(Product product) {
    product.favorite = !product.favorite;
    notifyListeners();
  }
}
