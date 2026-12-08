/// Domain entity representing a category.
class CategoryEntity {
  final int id;
  final String name;
  final DateTime? createAt;

  const CategoryEntity({
    required this.id,
    required this.name,
    this.createAt,
  });
}
