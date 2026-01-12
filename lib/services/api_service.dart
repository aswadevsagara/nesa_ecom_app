import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';
import '../utils/constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final String baseUrl = AppConstants.baseUrl;
  final Map<String, String> headers = {
    'Content-Type': 'application/json',
  };

  Future<ProductListResponse> fetchProducts({
    int skip = 0,
    int limit = 30, 
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl${AppConstants.productsEndpoint}?skip=$skip&limit=$limit'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return ProductListResponse.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }

  Future<Product> fetchProductById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl${AppConstants.productsEndpoint}/$id'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return Product.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load product: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load product: $e');
    }
  }

  Future<Product> updateProduct(int id, Product product) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl${AppConstants.productsEndpoint}/$id'),
        headers: headers,
        body: json.encode(product.toUpdateJson()),
      );

      if (response.statusCode == 200) {
        // The API returns the updated product
        return Product.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to update product: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }
}