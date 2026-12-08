import '../../domain/entities/category_entity.dart';

/// Data-layer model extending the domain entity with JSON (de)serialization.
/// Matches the API shape: { "id": 1, "name": "...", "createAt": "..." }
class CategoryModel extends CategoryEntity {
  const CategoryModel({
    required super.id,
    required super.name,
    super.createAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int,
      name: json['name'] as String,
      createAt: json['createAt'] != null
          ? DateTime.tryParse(json['createAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
