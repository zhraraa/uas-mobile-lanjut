import 'package:flutter/foundation.dart';
import 'package:uas_mobile_lanjut/core/network/api_exception.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/data/models/cart_model.dart';
import 'package:uas_mobile_lanjut/data/repositories/cart_repository.dart';

class CartViewmodel extends ChangeNotifier {
  CartViewmodel({CartRepository? repository})
    : _repository = repository ?? CartRepository();

  final CartRepository _repository;

  ViewState _state = ViewState.initial;
  String? _errorMessage;
  String? _message;
  CartModel? _cart;
  bool _isMutating = false;

  ViewState get state => _state;
  String? get errorMessage => _errorMessage;
  String? get message => _message;
  CartModel? get cart => _cart;
  bool get isLoading => _state == ViewState.loading;
  bool get isMutating => _isMutating;

  Future<void> _syncCartFromResponse(CartResponseModel res) async {
    _message = res.message;
    if (res.data.totalItems > 0 && res.data.items.isEmpty) {
      final refreshed = await _repository.getCart();
      _cart = refreshed.data;
    } else {
      _cart = res.data;
    }
    _state = ViewState.success;
  }

  Future<void> fetchCart() async {
    if (isLoading) return;

    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _repository.getCart();
      _cart = res.data;
      _message = res.message;
      _state = ViewState.success;
    } on ApiException catch (e) {
      _errorMessage = e.fieldErrors?.values.first ?? e.message;
      _state = ViewState.error;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan server: ${e.toString()}';
      _state = ViewState.error;
    }

    notifyListeners();
  }

  Future<bool> addItem({required int productId, required int quantity}) async {
    if (_isMutating) return false;
    _isMutating = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _repository.addItem(
        productId: productId,
        quantity: quantity,
      );
      await _syncCartFromResponse(res);
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.fieldErrors?.values.first ?? e.message;
      return false;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan server: ${e.toString()}';
      return false;
    } finally {
      _isMutating = false;
      notifyListeners();
    }
  }

  Future<bool> updateItemQuantity({
    required int itemId,
    required int quantity,
  }) async {
    if (_isMutating) return false;
    _isMutating = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _repository.updateItem(
        itemId: itemId,
        quantity: quantity,
      );
      await _syncCartFromResponse(res);
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.fieldErrors?.values.first ?? e.message;
      return false;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan server: ${e.toString()}';
      return false;
    } finally {
      _isMutating = false;
      notifyListeners();
    }
  }

  Future<bool> removeItem(int itemId) async {
    if (_isMutating) return false;
    _isMutating = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _repository.removeItem(itemId);
      await _syncCartFromResponse(res);
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.fieldErrors?.values.first ?? e.message;
      return false;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan server: ${e.toString()}';
      return false;
    } finally {
      _isMutating = false;
      notifyListeners();
    }
  }

  Future<bool> clearCart() async {
    if (_isMutating) return false;
    _isMutating = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final res = await _repository.clearCart();
      await _syncCartFromResponse(res);
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.fieldErrors?.values.first ?? e.message;
      return false;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan server: ${e.toString()}';
      return false;
    } finally {
      _isMutating = false;
      notifyListeners();
    }
  }
}
