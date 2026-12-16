import 'package:flutter/foundation.dart';
import 'package:uas_mobile_lanjut/core/network/api_exception.dart';
import 'package:uas_mobile_lanjut/core/state/view_state.dart';
import 'package:uas_mobile_lanjut/data/models/category_model.dart';
import 'package:uas_mobile_lanjut/data/repositories/category_repository.dart';


class CategoryViewmodel extends ChangeNotifier{
  CategoryViewmodel({
    CategoryRepository? repository,
  }) : _repository = repository ?? CategoryRepository();

  final CategoryRepository _repository;



  List<CategoryModel> _categories = [];
  ViewState _categoryState = ViewState.initial;
  String? _errorMessage;
  CategoryModel? _result;
  bool _isActionLoading = false;

  List<CategoryModel> get categories => _categories;
  ViewState get categoryState => _categoryState;
  String? get errorMessage => _errorMessage;
  CategoryModel? get result => _result;
  bool get isLoading => _categoryState == ViewState.loading;
  bool get isActionLoading => _isActionLoading;

  Future<void> getAllCategories() async {
    if (isLoading) return;

    _categories = [];
    _categoryState = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final data = await _repository.getAllCategories();
      _categories = data;
      _categoryState = categories.isEmpty ? ViewState.empty : ViewState.success;
    } on ApiException catch (e) {
      _errorMessage = e.message;
      _categoryState = ViewState.error;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan: ${e.toString()}';
      _categoryState = ViewState.error;
    } finally {
      notifyListeners();
    }
  }

Future<bool> addCategory({
    required String name,
    required String description,
    required bool isActive,
  }) async {
    if (_isActionLoading) return false;

    _isActionLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _result = await _repository.addCategory(
        name: name,
        description: description,
        isActive: isActive,
      );
      _categoryState = ViewState.success;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.fieldErrors?.values.first ?? e.message;
      _categoryState = ViewState.error;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan tak terduga. Silakan coba lagi.';
      _categoryState = ViewState.error;
      notifyListeners();
      return false;
    } finally {
      _isActionLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateCategory({
    required int id,
    required String name,
    required String description,
    required bool isActive,
  }) async {
    if (_isActionLoading) return false;

    _isActionLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _result = await _repository.updateCategory(
        id: id,
        name: name,
        description: description,
        isActive: isActive,
      );
      _categoryState = ViewState.success;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.fieldErrors?.values.first ?? e.message;
      _categoryState = ViewState.error;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'Terjadi kesalahan tak terduga. Silakan coba lagi.';
      _categoryState = ViewState.error;
      notifyListeners();
      return false;
    } finally {
      _isActionLoading = false;
      notifyListeners();
    }
  }

  Future<bool> deleteCategory({
    required int id
    }) async {
    if (_isActionLoading) return false;

    _isActionLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _repository.deleteCategory(id:id);
      _categories.removeWhere((category) => category.id == id);
      _categoryState = _categories.isEmpty ? ViewState.empty : ViewState.success;

      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _errorMessage = e.fieldErrors?.values.first ?? e.message;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'gagal menghapus kategori. Silahkan coba lagi.';
      notifyListeners();
      return false;
    } finally {
      _isActionLoading = false;
      notifyListeners();
    }
  }

}