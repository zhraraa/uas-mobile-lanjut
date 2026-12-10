import 'package:uas_mobile_lanjut/data/models/product_model.dart';

class PaginationModel {
  final int currentPage;
  final int perPage;
  final int total;
  final int lastPage;

  const PaginationModel({
    required this.currentPage,
    required this.perPage,
    required this.total,
    required this.lastPage,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      currentPage: json['current_page'] ?? 1,
      perPage: json['per_page'] ?? 10,
      total: json['total'] ?? 0,
      lastPage: json['last_page'] ?? 1,
    );
  }
}

class ProductListResponse {
  final List<ProductModel> products;
  final PaginationModel pagination;

  const ProductListResponse({
    required this.products,
    required this.pagination,
  });

  factory ProductListResponse.fromJson(Map<String, dynamic> json) {
    final List<dynamic> dataList = json['data'] ?? [];
    return ProductListResponse(
      products: dataList.map((item) => ProductModel.fromJson(item as Map<String, dynamic>)).toList(),
      pagination: PaginationModel.fromJson((json['pagination'] as Map<String, dynamic>?) ?? {}),
    );
  }
}