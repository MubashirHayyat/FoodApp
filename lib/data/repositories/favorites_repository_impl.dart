import '../../domain/entities/food_item.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../../domain/repositories/food_repository.dart';
import '../../core/errors/failures.dart';
import '../datasources/local/favorites_local_data_source.dart';

/// Implementation of FavoritesRepository
class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl(
    this.localDataSource,
    this.foodRepository,
  );

  final FavoritesLocalDataSource localDataSource;
  final FoodRepository foodRepository;

  @override
  Future<({List<FoodItem>? data, Failure? error})> getFavorites() async {
    try {
      final favoriteIds = await localDataSource.getFavoriteIds();
      final List<FoodItem> favorites = [];

      for (final id in favoriteIds) {
        final result = await foodRepository.getFoodItemById(id);
        if (result.data != null) {
          favorites.add(result.data!);
        }
      }

      return (data: favorites, error: null);
    } catch (e) {
      return (
        data: null,
        error: CacheFailure('Failed to fetch favorites: $e'),
      );
    }
  }

  @override
  Future<({bool? success, Failure? error})> addToFavorites(
    String foodItemId,
  ) async {
    try {
      await localDataSource.addToFavorites(foodItemId);
      return (success: true, error: null);
    } catch (e) {
      return (
        success: null,
        error: CacheFailure('Failed to add to favorites: $e'),
      );
    }
  }

  @override
  Future<({bool? success, Failure? error})> removeFromFavorites(
    String foodItemId,
  ) async {
    try {
      await localDataSource.removeFromFavorites(foodItemId);
      return (success: true, error: null);
    } catch (e) {
      return (
        success: null,
        error: CacheFailure('Failed to remove from favorites: $e'),
      );
    }
  }

  @override
  Future<({bool? isFavorite, Failure? error})> isFavorite(
    String foodItemId,
  ) async {
    try {
      final isFav = await localDataSource.isFavorite(foodItemId);
      return (isFavorite: isFav, error: null);
    } catch (e) {
      return (
        isFavorite: null,
        error: CacheFailure('Failed to check favorite status: $e'),
      );
    }
  }
}

