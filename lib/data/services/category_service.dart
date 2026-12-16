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

  Future<CategoryModel> addCategory({
    required String name,
    required String description,
    required bool isActive,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.categories,
      body: {
        'name': name,
        'description': description,
        'is_active': isActive,
      },
    );

    final data = (response['data'] as Map<String, dynamic>?) ?? response;
    return CategoryModel.fromJson(data);
  }

  Future<CategoryModel> updateCategory({
    required int id,
    required String name,
    required String description,
    required bool isActive,
  }) async {
    final response = await _apiClient.put(
      '${ApiConstants.categories}/$id',
      body: {
        'name': name,
        'description': description,
        'is_active': isActive,
      },
    );

    final data = (response['data'] as Map<String, dynamic>?) ?? response;
    return CategoryModel.fromJson(data);
  }

  Future<void> deleteCategory({
    required int id
  }) async {
    await _apiClient.delete(
      '${ApiConstants.categories}/$id',
    );
  }

}
