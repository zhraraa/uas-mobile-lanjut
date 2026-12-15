import 'package:uas_mobile_lanjut/data/models/cart_model.dart';
import 'package:uas_mobile_lanjut/data/services/cart_service.dart';

class CartRepository {
  CartRepository({CartService? cartService})
    : _cartService = cartService ?? CartService();

  final CartService _cartService;

  Future<CartResponseModel> getCart() {
    return _cartService.getCart();
  }

  Future<CartResponseModel> addItem({
    required int productId,
    required int quantity,
  }) {
    return _cartService.addItem(productId: productId, quantity: quantity);
  }

  Future<CartResponseModel> updateItem({
    required int itemId,
    required int quantity,
  }) {
    return _cartService.updateItem(itemId: itemId, quantity: quantity);
  }

  Future<CartResponseModel> removeItem(int itemId) {
    return _cartService.removeItem(itemId);
  }

  Future<CartResponseModel> clearCart() {
    return _cartService.clearCart();
  }
}
