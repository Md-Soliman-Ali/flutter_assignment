import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ApiService {
  static const String _baseUrl = "http://35.73.30.144:2008/api/v1/ReadProduct";

  static Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data["status"] == "success" && data["data"] != null) {
        List products = data["data"];
        return products.map((e) => Product.fromJson(e)).toList();
      } else {
        throw Exception("Invalid API response");
      }
    } else {
      throw Exception("Failed to load products (Status: ${response.statusCode})");
    }
  }
}
