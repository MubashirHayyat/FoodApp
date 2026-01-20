import '../../domain/entities/food_item.dart';

/// Food item data model extending the domain entity
class FoodItemModel extends FoodItem {
  const FoodItemModel({
    required super.id,
    required super.name,
    required super.category,
    required super.imageUrl,
    required super.price,
    required super.description,
    required super.rating,
    required super.availability,
  });

  /// Create a FoodItemModel from JSON
  factory FoodItemModel.fromJson(Map<String, dynamic> json) {
    return FoodItemModel(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      imageUrl: json['imageUrl'] as String,
      price: (json['price'] as num).toDouble(),
      description: json['description'] as String,
      rating: (json['rating'] as num).toDouble(),
      availability: json['availability'] as bool,
    );
  }

  /// Convert FoodItemModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'imageUrl': imageUrl,
      'price': price,
      'description': description,
      'rating': rating,
      'availability': availability,
    };
  }

  /// Create a FoodItemModel from domain entity
  factory FoodItemModel.fromEntity(FoodItem entity) {
    return FoodItemModel(
      id: entity.id,
      name: entity.name,
      category: entity.category,
      imageUrl: entity.imageUrl,
      price: entity.price,
      description: entity.description,
      rating: entity.rating,
      availability: entity.availability,
    );
  }

  /// Convert to domain entity
  FoodItem toEntity() {
    return FoodItem(
      id: id,
      name: name,
      category: category,
      imageUrl: imageUrl,
      price: price,
      description: description,
      rating: rating,
      availability: availability,
    );
  }
}

