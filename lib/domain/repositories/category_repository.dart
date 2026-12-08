import '../entities/category_entity.dart';

/// Contract for category CRUD operations (domain layer).
abstract class CategoryRepository {
  Future<List<CategoryEntity>> getCategories();

  Future<CategoryEntity> createCategory(String name);

  Future<CategoryEntity> updateCategory(int id, String name);

  Future<void> deleteCategory(int id);
}
