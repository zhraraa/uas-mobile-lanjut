import 'package:flutter/foundation.dart';
import 'package:uas_mobile_lanjut/core/network/api_exception.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/data/models/category_model.dart';
import 'package:uas_mobile_lanjut/data/models/product_model.dart';
import 'package:uas_mobile_lanjut/data/repositories/category_repository.dart';
import 'package:uas_mobile_lanjut/data/repositories/product_repository.dart';

class ProductViewmodel extends ChangeNotifier {
  ProductViewmodel({
    ProductRepository? repository,
    CategoryRepository? categoryRepository,
  })  : _productRepository = repository ?? ProductRepository(),
        _categoryRepository = categoryRepository ?? CategoryRepository();

  final ProductRepository _productRepository;
  final CategoryRepository _categoryRepository;

  List<ProductModel> _products = [];
  List<CategoryModel> _categories = [];
  ViewState _productState = ViewState.initial;
  String? _errorMessage;
  ProductModel? _result;
  bool _isActionLoading = false;

  int _currentPage = 1;
  int _lastPage = 1;
  bool _isLoadingNextPage = false;

  List<ProductModel> get products => _products;
  List<CategoryModel> get categories => _categories;
  ViewState get productState => _productState;
  String? get errorMessage => _errorMessage;
  ProductModel? get result => _result;
  bool get isLoading => _productState == ViewState.loading;
  bool get isActionLoading => _isActionLoading;
  bool get isLoadingNextPage => _isLoadingNextPage;
  bool get hasNextPage => _currentPage < _lastPage;

  Future<void> getAllProducts() async {
    if (isLoading) return;

    _products = [];
    _currentPage = 1;
    _lastPage = 1;
    _productState = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _productRepository.getAllProducts();
      _products = response.products;
      _currentPage = response.pagination.currentPage;
      _lastPage = response.pagination.lastPage;
      _productState = _products.isEmpty ? ViewState.empty : ViewState.success;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _productState = ViewState.error;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan: ${e.toString()}';
      _productState = ViewState.error;
    } finally {
      notifyListeners();
    }
  }

  Future<void> loadNextPage() async {
    if (_isLoadingNextPage || !hasNextPage) return;

    _isLoadingNextPage = true;
    notifyListeners();

    try {
      final response = await _productRepository.getAllProducts(
        queryParams: {'page': _currentPage + 1},
      );
      _products.addAll(response.products);
      _currentPage = response.pagination.currentPage;
      _lastPage = response.pagination.lastPage;
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoadingNextPage = false;
      notifyListeners();
    }
  }

  Future<void> getAllCategories() async {
    try {
      _categories = await _categoryRepository.getAllCategories();
    } on ApiException catch (e) {
      _errorMessage = e.message;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      notifyListeners();
    }
  }

  Future<bool> addProduct({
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
    if (_isActionLoading) return false;

    _isActionLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _result = await _productRepository.addProduct(
        categoryId: categoryId,
        name: name,
        sku: sku,
        description: description,
        price: price,
        stock: stock,
        weight: weight,
        isActive: isActive,
        imageBytes: imageBytes,
        imageName: imageName,
      );
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.fieldErrors?.values.first ?? e.message;
      return false;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan tak terduga. Silakan coba lagi.';
      return false;
    } finally {
      _isActionLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProduct({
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
    if (_isActionLoading) return false;

    _isActionLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _result = await _productRepository.updateProduct(
        id: id,
        categoryId: categoryId,
        name: name,
        sku: sku,
        description: description,
        price: price,
        stock: stock,
        weight: weight,
        isActive: isActive,
        imageBytes: imageBytes,
        imageName: imageName,
      );
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.fieldErrors?.values.first ?? e.message;
      return false;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan tak terduga. Silakan coba lagi.';
      return false;
    } finally {
      _isActionLoading = false;
      notifyListeners();
    }
  }

  Future<bool> deleteProduct({required int id}) async {
    if (_isActionLoading) return false;

    _isActionLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _productRepository.deleteProduct(id: id);
      _products.removeWhere((product) => product.id == id);
      _productState = _products.isEmpty ? ViewState.empty : ViewState.success;
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.fieldErrors?.values.first ?? e.message;
      return false;
    } catch (e) {
      _errorMessage = 'Gagal menghapus produk. Silakan coba lagi.';
      return false;
    } finally {
      _isActionLoading = false;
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
