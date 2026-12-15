import 'package:uas_mobile_lanjut/core/constants/api_constants.dart';
import 'package:uas_mobile_lanjut/core/network/api_client.dart';
import 'package:uas_mobile_lanjut/data/models/cart_model.dart';

class CartService {
  CartService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  // GET /cart
  Future<CartResponseModel> getCart() async {
    final response = await _apiClient.get(ApiConstants.cart);
    return CartResponseModel.fromJson(response);
  }

  // POST /cart/items
  Future<CartResponseModel> addItem({
    required int productId,
    required int quantity,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.cartItems,
      body: {'product_id': productId, 'quantity': quantity},
    );
    return CartResponseModel.fromJson(response);
  }

  // PUT /cart/items/{id}
  Future<CartResponseModel> updateItem({
    required int itemId,
    required int quantity,
  }) async {
    final response = await _apiClient.put(
      '${ApiConstants.cartItems}/$itemId',
      body: {'quantity': quantity},
    );
    return CartResponseModel.fromJson(response);
  }

  // DELETE /cart/items/{id}
  Future<CartResponseModel> removeItem(int itemId) async {
    final response = await _apiClient.delete(
      '${ApiConstants.cartItems}/$itemId',
    );
    return CartResponseModel.fromJson(response);
  }

  // DELETE /cart
  Future<CartResponseModel> clearCart() async {
    final response = await _apiClient.delete(ApiConstants.cart);
    return CartResponseModel.fromJson(response);
  }
}
