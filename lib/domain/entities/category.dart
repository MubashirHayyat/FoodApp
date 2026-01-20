import 'package:equatable/equatable.dart';

/// Category entity representing a food category
class Category extends Equatable {
  const Category({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.description,
  });

  final String id;
  final String name;
  final String imageUrl;
  final String description;

  @override
  List<Object> get props => [id, name, imageUrl, description];

  /// Create a copy with updated fields
  Category copyWith({
    String? id,
    String? name,
    String? imageUrl,
    String? description,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
    );
  }
}

