import 'package:flutter/foundation.dart';
import 'package:uas_mobile_lanjut/core/network/api_exception.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/data/models/category_model.dart';
import 'package:uas_mobile_lanjut/data/models/product_model.dart';
import 'package:uas_mobile_lanjut/data/repositories/cart_repository.dart';
import 'package:uas_mobile_lanjut/data/repositories/category_repository.dart';
import 'package:uas_mobile_lanjut/data/repositories/product_repository.dart';

class KatalogViewmodel extends ChangeNotifier {
  KatalogViewmodel({ProductRepository? repository, CategoryRepository? categoryRepository, CartRepository? cartRepository})
    : _productRepository = repository ?? ProductRepository(),
    _categoryRepository = categoryRepository ?? CategoryRepository(),
    _cartRepository = cartRepository ?? CartRepository();

  final ProductRepository _productRepository;
  final CategoryRepository _categoryRepository;
  final CartRepository _cartRepository;

  List<CategoryModel> _categories = [];
  List<ProductModel> _products = [];
  ViewState _productState = ViewState.initial;
  ViewState _categoryState = ViewState.initial;
  String? _errorMessage;
  int? _selectedCategoryId;
  
  List<ProductModel> get products => _products;
  List<CategoryModel> get categories => _categories;
  String? get errorMessage => _errorMessage;
  ViewState get productState => _productState;
  bool get isLoading => _productState == ViewState.loading || _categoryState == ViewState.loading;
  int? get selectedCategoryId => _selectedCategoryId;
  
  set selectedCategoryId(int? value) {
    _selectedCategoryId = value;
    notifyListeners();
  }

  int _currentPage = 1;
  int _lastPage = 1;
  bool _isLoadingNextPage = false;

  bool get isLoadingNextPage => _isLoadingNextPage;
  bool get hasNextPage => _currentPage < _lastPage;

  int? _addingProductId;
  String? _addToCartMessage;
  bool _isAddingToCart = false;


  int? get addingProductId => _addingProductId;
  String? get addToCartMessage => _addToCartMessage;
  bool get isAddingToCart => _isAddingToCart;

  Future<void> getAllProducts() async {
    _products = [];
    _currentPage = 1;
    _lastPage = 1;
    _productState = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _productRepository.getAllProducts(categoryId: _selectedCategoryId);
      _products = response.products;
      _currentPage = response.pagination.currentPage;
      _lastPage = response.pagination.lastPage;
      _productState = _products.isEmpty ? ViewState.empty : ViewState.success;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _productState = ViewState.error;
    } catch (e) {
      _errorMessage = e.toString();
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
      final response = await _productRepository.getAllProducts(categoryId: _selectedCategoryId, queryParams: {'page': _currentPage + 1});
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

  Future<void> searchProducts(String value) async {
    _products = [];
    _productState = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    if (value.trim().isEmpty) {
      getAllProducts();
      return;
    }

    try {
      final response = await _productRepository.getAllProducts(search: true, queryParams: {'keyword': value});
      _products = response.products;
      _currentPage = response.pagination.currentPage;
      _lastPage = response.pagination.lastPage;
      _productState = _products.isEmpty ? ViewState.empty : ViewState.success;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _productState = ViewState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _productState = ViewState.error;
    } finally {
      notifyListeners();
    }
  }

  Future<void> getAllCategories() async {
    _categories = [];
    _categoryState = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final data = await _categoryRepository.getAllCategories();
      _categories = data;
      _categoryState = ViewState.success;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _categoryState = ViewState.error;
    } catch (e) {
      _errorMessage = e.toString();
      _categoryState = ViewState.error;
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

  Future<bool> addToCart(int productId) async {
    if (_addingProductId != null || _isAddingToCart) return false;
    
    _isAddingToCart = true;
    _addingProductId = productId;
    _errorMessage = null;
    _addToCartMessage = null;
    notifyListeners();

    try{
      final response = await _cartRepository.addItem(productId: _addingProductId!, quantity: 1);
      _addToCartMessage = response.message;

      return true;
    }
    on ApiException catch (e) {
      _errorMessage = e.message;

      return false;
    } catch (e) {
      _errorMessage = e.toString();
      
      return false;
    } finally {
      _addingProductId = null;
      _isAddingToCart = false;
      notifyListeners();
    }
  }
}