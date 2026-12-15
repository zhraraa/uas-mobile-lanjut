class CartProductModel {
  final int id;
  final String name;
  final String sku;
  final String? imageUrl;
  final bool isActive;

  CartProductModel({
    required this.id,
    required this.name,
    required this.sku,
    this.imageUrl,
    required this.isActive,
  });

  factory CartProductModel.fromJson(Map<String, dynamic> json) {
    return CartProductModel(
      id: json['id'] ?? 0,
      name: json['name']?.toString() ?? '',
      sku: json['sku']?.toString() ?? '',
      imageUrl: json['image_url']?.toString(),
      isActive: json['is_active'] == true || json['is_active'] == 1,
    );
  }
}

class CartItemModel {
  final int id;
  final CartProductModel product;
  final int quantity;
  final double price;
  final double subtotal;

  CartItemModel({
    required this.id,
    required this.product,
    required this.quantity,
    required this.price,
    required this.subtotal,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'] ?? 0,
      product: CartProductModel.fromJson(
        (json['product'] as Map<String, dynamic>?) ?? {},
      ),
      quantity: int.tryParse(json['quantity']?.toString() ?? '0') ?? 0,
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0,
      subtotal: double.tryParse(json['subtotal']?.toString() ?? '0') ?? 0,
    );
  }
}

class CartModel {
  final int id;
  final String status;
  final int totalItems;
  final double totalPrice;
  final List<CartItemModel> items;

  CartModel({
    required this.id,
    required this.status,
    required this.totalItems,
    required this.totalPrice,
    required this.items,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'] as List<dynamic>? ?? [];
    return CartModel(
      id: json['id'] ?? 0,
      status: json['status']?.toString() ?? 'active',
      totalItems: int.tryParse(json['total_items']?.toString() ?? '0') ?? 0,
      totalPrice: double.tryParse(json['total_price']?.toString() ?? '0') ?? 0,
      items: rawItems
          .map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class CartResponseModel {
  final bool success;
  final String message;
  final CartModel data;

  CartResponseModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory CartResponseModel.fromJson(Map<String, dynamic> json) {
    return CartResponseModel(
      success: json['success'] == true,
      message: json['message']?.toString() ?? '',
      data: CartModel.fromJson((json['data'] as Map<String, dynamic>?) ?? {}),
    );
  }
}
