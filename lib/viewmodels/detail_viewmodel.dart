import 'package:flutter/foundation.dart';
import 'package:uas_mobile_lanjut/core/network/api_exception.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/data/models/product_model.dart';
import 'package:uas_mobile_lanjut/data/repositories/cart_repository.dart';
import 'package:uas_mobile_lanjut/data/repositories/product_repository.dart';

class DetailViewmodel extends ChangeNotifier {
  DetailViewmodel({ProductRepository? repository, CartRepository? cartRepository})
    : _productRepository = repository ?? ProductRepository(), _cartRepository = cartRepository ?? CartRepository();

  final ProductRepository _productRepository;
  final CartRepository _cartRepository;

  ProductModel? _product;
  ViewState _state = ViewState.initial;
  String? _errorMessage;
  int _qty = 1;

  ProductModel? get product => _product;
  ViewState get state => _state;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _state == ViewState.loading;
  int get qty => _qty;

  bool _isAddToCartLoading = false;
  String? _addToCartMessage;

  bool get isAddToCartLoading => _isAddToCartLoading;
  String? get addToCartMessage => _addToCartMessage;

  void increaseQty() {
    if (product != null && _qty >= product!.stock) {
      return;
    }

    _qty++;
    notifyListeners();
  }

  void decreaseQty() {
    if (_qty > 1) {
      _qty--;
      notifyListeners();
    }
  }

  Future<void> getProductById(int id) async {
    _product = null;
    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _productRepository.getProductById(id);

      _product = result;
      _state = ViewState.success;
    } on ApiException catch(e) {
      _state = ViewState.error;
      _errorMessage = e.message;
    } catch (e) {
      _state = ViewState.error;
      _errorMessage = e.toString();
    } finally {
      notifyListeners();
    }
  }

  String formatPrice(String rawPrice) {
    final number = double.tryParse(rawPrice)?.toInt() ?? 0;
    final formatted = number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
    return 'Rp $formatted';
  }

  Future<bool> addToCart() async {
    if (_isAddToCartLoading || product == null) return false;

    _isAddToCartLoading = true;
    _addToCartMessage = null;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _cartRepository.addItem(productId: product!.id, quantity: _qty);
      _addToCartMessage = response.message;
      _isAddToCartLoading = false;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _addToCartMessage = null;
      _isAddToCartLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = e.toString();
      _addToCartMessage = null;
      _isAddToCartLoading = false;
      notifyListeners();
      return false;
    }
  }
}