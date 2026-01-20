import '../entities/food_item.dart';
import '../repositories/food_repository.dart';
import '../../core/errors/failures.dart';

/// Use case for getting featured food items
class GetFeaturedItems {
  const GetFeaturedItems(this.repository);

  final FoodRepository repository;

  /// Execute the use case
  Future<({List<FoodItem>? data, Failure? error})> call({
    int limit = 5,
  }) async {
    return repository.getFeaturedItems(limit: limit);
  }
}

