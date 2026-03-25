import 'dart:convert';
import 'package:flutter_interview/Model/product_model.dart';
import 'package:http/http.dart' as http;

class ProductRepository {
  final String baseUrl = "https://fakestoreapi.com/products";

  Future<List<ProductModel>> fetchProducts() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) {
        return ProductModel.fromJson(json);
      }).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}