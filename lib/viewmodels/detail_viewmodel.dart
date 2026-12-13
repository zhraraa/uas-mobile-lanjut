import 'package:flutter/foundation.dart';
import 'package:uas_mobile_lanjut/core/network/api_exception.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/data/models/product_model.dart';
import 'package:uas_mobile_lanjut/data/repositories/product_repository.dart';

class DetailViewmodel extends ChangeNotifier {
  DetailViewmodel({ProductRepository? repository})
    : _productRepository = repository ?? ProductRepository();

  final ProductRepository _productRepository;

  ProductModel? _product;
  ViewState _state = ViewState.initial;
  String? _errorMessage;

  ProductModel? get product => _product;
  ViewState get state => _state;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _state == ViewState.loading;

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
}