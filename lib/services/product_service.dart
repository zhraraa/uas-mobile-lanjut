import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ProductService {
  static const String baseUrl = 'https://mola.forloop.my.id/api';
  static const String apiKey = 'moL@-2026';

  Future<List<ProductModel>> fetchProduct({int? categoryId}) async {
    final String endpoint = categoryId != null
        ? '$baseUrl/products?category_id=$categoryId'
        : '$baseUrl/products';

    final url = Uri.parse(endpoint);

    final response = await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'api-key': apiKey,
      }
    );

    if (response.statusCode == 200){
      final Map<String, dynamic> jsonData = jsonDecode(response.body); 

      final List<dynamic> dataList = jsonData['data'];

      return dataList.map((item) => ProductModel.fromJson(item)).toList();
    } else {
      throw Exception('Gagal mengambil data produk: ${response.statusCode}');
    }
  }
}