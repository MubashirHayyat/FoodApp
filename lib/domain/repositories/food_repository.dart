import '../entities/food_item.dart';
import '../entities/category.dart';
import '../../core/errors/failures.dart';

/// Abstract repository interface for food-related operations
abstract class FoodRepository {
  /// Get all food categories
  Future<({List<Category>? data, Failure? error})> getCategories();

  /// Get all food items
  Future<({List<FoodItem>? data, Failure? error})> getFoodItems({
    String? categoryId,
    String? searchQuery,
    int page = 1,
    int limit = 20,
  });

  /// Get a specific food item by ID
  Future<({FoodItem? data, Failure? error})> getFoodItemById(String id);

  /// Get featured food items
  Future<({List<FoodItem>? data, Failure? error})> getFeaturedItems({
    int limit = 5,
  });
}

