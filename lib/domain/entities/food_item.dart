import 'package:equatable/equatable.dart';

/// Food item entity representing a food product
class FoodItem extends Equatable {
  const FoodItem({
    required this.id,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.price,
    required this.description,
    required this.rating,
    required this.availability,
  });

  final String id;
  final String name;
  final String category;
  final String imageUrl;
  final double price;
  final String description;
  final double rating;
  final bool availability;

  @override
  List<Object> get props => [
        id,
        name,
        category,
        imageUrl,
        price,
        description,
        rating,
        availability,
      ];

  /// Create a copy with updated fields
  FoodItem copyWith({
    String? id,
    String? name,
    String? category,
    String? imageUrl,
    double? price,
    String? description,
    double? rating,
    bool? availability,
  }) {
    return FoodItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      description: description ?? this.description,
      rating: rating ?? this.rating,
      availability: availability ?? this.availability,
    );
  }
}

