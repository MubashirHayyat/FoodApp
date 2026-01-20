import '../../domain/entities/food_item.dart';
import '../../domain/entities/category.dart';
import '../../domain/repositories/food_repository.dart';
import '../../core/errors/failures.dart';
import '../datasources/remote/food_remote_data_source.dart';

/// Implementation of FoodRepository
class FoodRepositoryImpl implements FoodRepository {
  const FoodRepositoryImpl(this.remoteDataSource);

  final FoodRemoteDataSource remoteDataSource;

  @override
  Future<({List<Category>? data, Failure? error})> getCategories() async {
    try {
      final categories = await remoteDataSource.getCategories();
      return (data: categories, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure('Failed to fetch categories: $e'),
      );
    }
  }

  @override
  Future<({List<FoodItem>? data, Failure? error})> getFoodItems({
    String? categoryId,
    String? searchQuery,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final items = await remoteDataSource.getFoodItems(
        categoryId: categoryId,
        searchQuery: searchQuery,
        page: page,
        limit: limit,
      );
      return (data: items, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure('Failed to fetch food items: $e'),
      );
    }
  }

  @override
  Future<({FoodItem? data, Failure? error})> getFoodItemById(String id) async {
    try {
      final item = await remoteDataSource.getFoodItemById(id);
      return (data: item, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure('Failed to fetch food item: $e'),
      );
    }
  }

  @override
  Future<({List<FoodItem>? data, Failure? error})> getFeaturedItems({
    int limit = 5,
  }) async {
    try {
      final items = await remoteDataSource.getFeaturedItems(limit: limit);
      return (data: items, error: null);
    } catch (e) {
      return (
        data: null,
        error: ServerFailure('Failed to fetch featured items: $e'),
      );
    }
  }
}

