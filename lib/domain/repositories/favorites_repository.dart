import '../entities/food_item.dart';
import '../../core/errors/failures.dart';

/// Abstract repository interface for favorites/wishlist operations
abstract class FavoritesRepository {
  /// Get all favorite food items
  Future<({List<FoodItem>? data, Failure? error})> getFavorites();

  /// Add item to favorites
  Future<({bool? success, Failure? error})> addToFavorites(String foodItemId);

  /// Remove item from favorites
  Future<({bool? success, Failure? error})> removeFromFavorites(
    String foodItemId,
  );

  /// Check if item is in favorites
  Future<({bool? isFavorite, Failure? error})> isFavorite(String foodItemId);
}

