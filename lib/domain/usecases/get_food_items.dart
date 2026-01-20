import '../entities/food_item.dart';
import '../repositories/food_repository.dart';
import '../../core/errors/failures.dart';

/// Use case for getting food items with optional filters
class GetFoodItems {
  const GetFoodItems(this.repository);

  final FoodRepository repository;

  /// Execute the use case
  Future<({List<FoodItem>? data, Failure? error})> call({
    String? categoryId,
    String? searchQuery,
    int page = 1,
    int limit = 20,
  }) async {
    return repository.getFoodItems(
      categoryId: categoryId,
      searchQuery: searchQuery,
      page: page,
      limit: limit,
    );
  }
}

