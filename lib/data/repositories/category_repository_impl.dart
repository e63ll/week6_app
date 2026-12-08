import '../../domain/entities/category_entity.dart';
import '../../domain/repositories/category_repository.dart';
import '../datasources/category_remote_datasource.dart';

/// Data-layer implementation of [CategoryRepository].
class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteDataSource dataSource;

  CategoryRepositoryImpl(this.dataSource);

  @override
  Future<List<CategoryEntity>> getCategories() => dataSource.fetchCategories();

  @override
  Future<CategoryEntity> createCategory(String name) =>
      dataSource.createCategory(name);

  @override
  Future<CategoryEntity> updateCategory(int id, String name) =>
      dataSource.updateCategory(id, name);

  @override
  Future<void> deleteCategory(int id) => dataSource.deleteCategory(id);
}
