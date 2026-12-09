import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mini_catalog/models/products_model.dart';

class ApiService {
  Future<ProductModel> fetchProducts () async {
    final response = await http.get(Uri.parse("https://wantapi.com/products.php"),
    );

    if (response.statusCode == 200) {
      final decodedData = jsonDecode(response.body);

      return ProductModel.fromJson(decodedData);
    } else {
      throw Exception("Failed to load products");
    }
  }
}