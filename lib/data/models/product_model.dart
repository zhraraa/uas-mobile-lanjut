import 'category_model.dart';

class ProductModel {
    final int id;
    final CategoryModel category;
    final String name;
    final String slug;
    final String sku;
    final String? description;
    final String price;
    final int stock;
    final dynamic weight;
    final String? image;
    final String? imageUrl;
    final bool isActive;

    ProductModel({
        required this.id,
        required this.category,
        required this.name,
        required this.slug,
        required this.sku,
        required this.description,
        required this.price,
        required this.stock,
        required this.weight,
        required this.image,
        required this.imageUrl,
        required this.isActive,
    });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      category: CategoryModel.fromJson(json['category']),
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      sku: json['sku'] ?? '',
      description: json['description'],
      price: json['price'].toString(),
      stock: json['stock'] ?? 0,
      weight: json['weight'],
      image: json['image'],
      imageUrl: json['image_url'],
      isActive: json['is_active'] ?? true,
    );
  }

}
