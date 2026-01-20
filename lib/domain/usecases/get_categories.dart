import '../entities/category.dart';
import '../repositories/food_repository.dart';
import '../../core/errors/failures.dart';

/// Use case for getting all food categories
class GetCategories {
  const GetCategories(this.repository);

  final FoodRepository repository;

  /// Execute the use case
  Future<({List<Category>? data, Failure? error})> call() async {
    return repository.getCategories();
  }
}

