import '../../domain/entities/furniture.dart';

class FurnitureModel extends Furniture {
  const FurnitureModel({
    required super.id,
    required super.name,
    required super.description,
    required super.image,
    required super.modelPath,
    required super.category,
  });

  factory FurnitureModel.fromJson(Map<String, dynamic> json) {
    return FurnitureModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      image: json['image'] as String,
      modelPath: json['modelPath'] as String,
      category: json['category'] as String,
    );
  }
}