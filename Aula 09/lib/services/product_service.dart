import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  final String baseUrl = "https://fakestoreapi.com/products";

  Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse(baseUrl));
    final data = jsonDecode(response.body);

    return data.map<Product>((e) => Product.fromJson(e)).toList();
  }

  Future<void> addProduct(Product product) async {
    await http.post(
      Uri.parse(baseUrl),
      body: jsonEncode(product.toJson()),
      headers: {'Content-Type': 'application/json'},
    );
  }

  Future<void> updateProduct(Product product) async {
    await http.put(
      Uri.parse("$baseUrl/${product.id}"),
      body: jsonEncode(product.toJson()),
      headers: {'Content-Type': 'application/json'},
    );
  }

  Future<void> deleteProduct(int id) async {
    await http.delete(Uri.parse("$baseUrl/$id"));
  }
}
