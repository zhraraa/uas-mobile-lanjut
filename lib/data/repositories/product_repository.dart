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
    return await _productService.addProduct(
      categoryId: categoryId,
      name: name.trim(),
      sku: sku.trim(),
      description: description?.trim(),
      price: price,
      stock: stock,
      weight: weight,
      isActive: isActive,
      imageBytes: imageBytes,
      imageName: imageName,
    );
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
    return await _productService.updateProduct(
      id: id,
      categoryId: categoryId,
      name: name.trim(),
      sku: sku.trim(),
      description: description?.trim(),
      price: price,
      stock: stock,
      weight: weight,
      isActive: isActive,
      imageBytes: imageBytes,
      imageName: imageName,
    );
  }

  Future<void> deleteProduct({required int id}) async {
    return await _productService.deleteProduct(id: id);
  }
}