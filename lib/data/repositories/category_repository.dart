import 'package:uas_mobile_lanjut/data/models/category_model.dart';
import 'package:uas_mobile_lanjut/data/services/category_service.dart';

class CategoryRepository{
  CategoryRepository({CategoryService? categoryService}) : _categoryService = categoryService ?? CategoryService();

  final CategoryService _categoryService;

  Future<List<CategoryModel>> getAllCategories() async {
    return await _categoryService.getAllCategories();
  }

  Future<CategoryModel> addCategory ({
    required String name, 
    required String description, 
    required bool isActive
    }) async {
    return await _categoryService.addCategory(
      name: name.trim(),
      description: description.trim(),
      isActive: isActive
      );
    }

  Future<CategoryModel> updateCategory({
    required int id,
    required String name,
    required String description,
    required bool isActive
  }) async {
    return await _categoryService.updateCategory(
      id: id,
      name: name.trim(),
      description: description.trim(),
      isActive: isActive
    );
  }

  Future<void> deleteCategory({
    required int id
  }) async {
    return await _categoryService.deleteCategory(id: id);
  }

}