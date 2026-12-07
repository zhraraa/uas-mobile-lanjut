import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category_model.dart';

class CategoryService {
  static const String baseUrl = 'https://mola.forloop.my.id/api';
  static const String apiKey = 'moL@-2026';

  Future<List<CategoryModel>> fetchCategories() async {
    final url = Uri.parse('$baseUrl/categories');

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

      return dataList.map((item) => CategoryModel.fromJson(item)).toList();
    } else {
      throw Exception('Gagal mengambil kategori: ${response.statusCode}');
    }
  }
}
