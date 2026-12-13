import 'package:uas_mobile_lanjut/data/models/category_model.dart';
import 'package:uas_mobile_lanjut/data/services/category_service.dart';

class CategoryRepository{
  CategoryRepository({CategoryService? categoryService}) : _categoryService = categoryService ?? CategoryService();

  final CategoryService _categoryService;

  Future<List<CategoryModel>> getAllCategories() async {
    return await _categoryService.getAllCategories();
  }
}