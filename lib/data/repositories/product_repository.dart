import 'package:uas_mobile_lanjut/data/models/product_list_response_model.dart';
import 'package:uas_mobile_lanjut/data/models/product_model.dart';
import 'package:uas_mobile_lanjut/data/services/product_service.dart';

class ProductRepository{
  ProductRepository({ProductService? productService}) : _productService = productService ?? ProductService();

  final ProductService _productService;

  Future<ProductListResponse> getAllProducts({int? categoryId, bool? search, Map<String, dynamic>? queryParams}) async {
    return await _productService.getAllProducts(categoryId: categoryId, search: search, queryParams: queryParams);
  }

  Future<ProductModel> getProductById(int id) async {
    return await _productService.getProductById(id);
  }
}