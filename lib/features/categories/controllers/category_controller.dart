import 'package:get/get.dart';

import '../../../core/network/api_exception.dart';
import '../../../domain/entities/category_entity.dart';
import '../../../domain/usecases/create_category_usecase.dart';
import '../../../domain/usecases/delete_category_usecase.dart';
import '../../../domain/usecases/get_categories_usecase.dart';
import '../../../domain/usecases/update_category_usecase.dart';

/// Categories controller — full CRUD with loading / error / empty states.
class CategoryController extends GetxController {
  final GetCategoriesUseCase getCategoriesUseCase;
  final CreateCategoryUseCase createCategoryUseCase;
  final UpdateCategoryUseCase updateCategoryUseCase;
  final DeleteCategoryUseCase deleteCategoryUseCase;

  CategoryController(
    this.getCategoriesUseCase,
    this.createCategoryUseCase,
    this.updateCategoryUseCase,
    this.deleteCategoryUseCase,
  );

  final RxList<CategoryEntity> categories = <CategoryEntity>[].obs;
  final RxBool isLoading = true.obs;
  final RxnString errorMessage = RxnString();

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  /// Loads categories (initial load & retry).
  Future<void> loadCategories() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      categories.assignAll(await getCategoriesUseCase());
    } on ApiException catch (e) {
      errorMessage.value = e.message;
    } finally {
      isLoading.value = false;
    }
  }

  /// Pull-to-refresh: reloads without the full-screen spinner.
  Future<void> refreshCategories() async {
    errorMessage.value = null;
    try {
      categories.assignAll(await getCategoriesUseCase());
    } on ApiException catch (e) {
      errorMessage.value = e.message;
      Get.snackbar('Error', e.message, snackPosition: SnackPosition.BOTTOM);
    }
  }

  /// Creates a category and appends it to the list. Returns success.
  Future<bool> addCategory(String name) async {
    try {
      final created = await createCategoryUseCase(name.trim());
      categories.add(created);
      return true;
    } on ApiException catch (e) {
      Get.snackbar('Error', e.message, snackPosition: SnackPosition.BOTTOM);
      return false;
    }
  }

  /// Renames a category in place. Returns success.
  Future<bool> editCategory(int id, String name) async {
    try {
      final updated = await updateCategoryUseCase(id, name.trim());
      final index = categories.indexWhere((c) => c.id == id);
      if (index != -1) categories[index] = updated;
      return true;
    } on ApiException catch (e) {
      Get.snackbar('Error', e.message, snackPosition: SnackPosition.BOTTOM);
      return false;
    }
  }

  /// Deletes a category from the list. Returns success.
  Future<bool> removeCategory(int id) async {
    try {
      await deleteCategoryUseCase(id);
      categories.removeWhere((c) => c.id == id);
      return true;
    } on ApiException catch (e) {
      Get.snackbar('Error', e.message, snackPosition: SnackPosition.BOTTOM);
      return false;
    }
  }
}
