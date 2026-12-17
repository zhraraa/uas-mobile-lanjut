import 'package:uas_mobile_lanjut/core/constants/api_constants.dart';
import 'package:uas_mobile_lanjut/core/network/api_client.dart';
import 'package:uas_mobile_lanjut/data/models/product_list_response_model.dart';
import 'package:uas_mobile_lanjut/data/models/product_model.dart';

class ProductService {
  ProductService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();
  
  final ApiClient _apiClient;

  Future<ProductListResponse> getAllProducts({int? categoryId, bool? search, Map<String, dynamic>? queryParams}) async {
    final response = await _apiClient.get(
      search != null && search == true
        ? '${ApiConstants.products}/search'
        : categoryId != null
          ? '${ApiConstants.products}/category/$categoryId'
          : ApiConstants.products,

      queryParams: queryParams,
    );

    return ProductListResponse.fromJson(response);
  }

  Future<ProductModel> getProductById(int id) async {
    final response = await _apiClient.get(
      '${ApiConstants.products}/$id',
    );

    return ProductModel.fromJson(response['data']);
  }

  Map<String, String> _buildMultipartFields({
    int? categoryId,
    required String name,
    required String sku,
    String? description,
    required double price,
    required int stock,
    double? weight,
    required bool isActive,
    bool isPutMethod = false,
  }) {
    return {
      if (isPutMethod) '_method': 'PUT',
      if (categoryId != null) 'category_id': categoryId.toString(),
      'name': name,
      'sku': sku,
      if (description != null && description.isNotEmpty) 'description': description,
      'price': price.toString(),
      'stock': stock.toString(),
      if (weight != null) 'weight': weight.toString(),
      'is_active': isActive ? '1' : '0',
    };
  }

  Future<ProductModel> addProduct({
    int? categoryId,
    required String name,
    required String sku,
    String? description,
    required double price,
    required int stock,
    double? weight,
    required bool isActive,
    List<int>? imageBytes,
    String? imageName,
  }) async {
    final fields = _buildMultipartFields(
      categoryId: categoryId,
      name: name,
      sku: sku,
      description: description,
      price: price,
      stock: stock,
      weight: weight,
      isActive: isActive,
    );

    final response = await _apiClient.postMultipart(
      ApiConstants.products,
      fileField: imageBytes != null ? 'image' : null,
      fileBytes: imageBytes,
      fileName: imageName,
      fields: fields,
    );

    final data = (response['data'] as Map<String, dynamic>?) ?? response;
    return ProductModel.fromJson(data);
  }

  Future<ProductModel> updateProduct({
    required int id,
    int? categoryId,
    required String name,
    required String sku,
    String? description,
    required double price,
    required int stock,
    double? weight,
    required bool isActive,
    List<int>? imageBytes,
    String? imageName,
  }) async {
    final Map<String, dynamic> response;

    if (imageBytes != null && imageName != null) {
      final fields = _buildMultipartFields(
        categoryId: categoryId,
        name: name,
        sku: sku,
        description: description,
        price: price,
        stock: stock,
        weight: weight,
        isActive: isActive,
        isPutMethod: true,
      );

      response = await _apiClient.postMultipart(
        '${ApiConstants.products}/$id',
        fileField: 'image',
        fileBytes: imageBytes,
        fileName: imageName,
        fields: fields,
      );
    } else {
      response = await _apiClient.put(
        '${ApiConstants.products}/$id',
        body: {
          'category_id': categoryId,
          'name': name,
          'sku': sku,
          'description': (description != null && description.isNotEmpty)
              ? description
              : null,
          'price': price,
          'stock': stock,
          'weight': weight,
          'is_active': isActive,
        },
      );
    }

    final data = (response['data'] as Map<String, dynamic>?) ?? response;
    return ProductModel.fromJson(data);
  }

  Future<void> deleteProduct({required int id}) async {
    await _apiClient.delete('${ApiConstants.products}/$id');
  }
}