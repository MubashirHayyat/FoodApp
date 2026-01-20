import 'package:hive_flutter/hive_flutter.dart';
import '../../../core/constants/app_constants.dart';

/// Local data source for favorites operations using Hive
abstract class FavoritesLocalDataSource {
  Future<List<String>> getFavoriteIds();
  Future<void> addToFavorites(String foodItemId);
  Future<void> removeFromFavorites(String foodItemId);
  Future<bool> isFavorite(String foodItemId);
}

/// Implementation of FavoritesLocalDataSource using Hive
class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  Box? _favoritesBox;

  /// Initialize the favorites box
  Future<void> init() async {
    _favoritesBox = await Hive.openBox(AppConstants.favoritesKey);
  }

  @override
  Future<List<String>> getFavoriteIds() async {
    if (_favoritesBox == null) await init();
    return _favoritesBox!.values.cast<String>().toList();
  }

  @override
  Future<void> addToFavorites(String foodItemId) async {
    if (_favoritesBox == null) await init();
    await _favoritesBox!.put(foodItemId, foodItemId);
  }

  @override
  Future<void> removeFromFavorites(String foodItemId) async {
    if (_favoritesBox == null) await init();
    await _favoritesBox!.delete(foodItemId);
  }

  @override
  Future<bool> isFavorite(String foodItemId) async {
    if (_favoritesBox == null) await init();
    return _favoritesBox!.containsKey(foodItemId);
  }
}

