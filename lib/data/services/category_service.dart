import 'package:uas_mobile_lanjut/core/constants/api_constants.dart';
import 'package:uas_mobile_lanjut/core/network/api_client.dart';
import 'package:uas_mobile_lanjut/data/models/category_model.dart';

class CategoryService {
  CategoryService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();
  
  final ApiClient _apiClient;

  Future<List<CategoryModel>> getAllCategories() async {
    
    final response = await _apiClient.get(
      ApiConstants.categories,
    );

    final List<dynamic> dataList = response['data'] ?? [];
    return dataList.map((item) => CategoryModel.fromJson(item as Map<String, dynamic>)).toList();
  }
}
