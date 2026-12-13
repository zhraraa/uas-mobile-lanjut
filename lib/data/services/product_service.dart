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
}