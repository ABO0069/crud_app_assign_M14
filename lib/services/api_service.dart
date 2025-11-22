import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart'; 

class ApiService {
  static const String baseUrl = "http://35.73.30.144:2008/api/v1";

  static Future<List<Product>> fetchProducts() async {
    final url = Uri.parse("$baseUrl/ReadProduct");
    
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> decodedData = jsonDecode(response.body);
        final List<dynamic> data = decodedData['data'];  
        return data.map((e) => Product.fromJson(e)).toList();
      } else {
        throw Exception("Failed to load products");
      }
    } catch (e) {
      throw Exception("Error fetching data: $e");
    }
  }

  static Future<bool> createProduct(Product product) async {
    final url = Uri.parse("$baseUrl/CreateProduct");
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(product.toJson()),
    );
    return response.statusCode == 200;
  }

  static Future<bool> updateProduct(String id, Product product) async {
    final url = Uri.parse("$baseUrl/UpdateProduct/$id");
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(product.toJson()),
    );
    return response.statusCode == 200;
  }

  static Future<bool> deleteProduct(String id) async {
    final url = Uri.parse("$baseUrl/DeleteProduct/$id");
    final response = await http.get(url);
    return response.statusCode == 200;
  }
}