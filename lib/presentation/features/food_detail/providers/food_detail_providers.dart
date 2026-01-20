import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../domain/entities/food_item.dart';
import '../../../../core/providers/providers.dart';

/// Food Item Detail Provider
final foodItemDetailProvider =
    FutureProvider.family<FoodItem, String>((ref, foodItemId) async {
  final repository = ref.watch(foodRepositoryProvider);
  final result = await repository.getFoodItemById(foodItemId);
  if (result.error != null) {
    throw result.error!;
  }
  if (result.data == null) {
    throw Exception('Food item not found');
  }
  return result.data!;
});

/// Is Favorite Provider
final isFavoriteProvider =
    FutureProvider.family<bool, String>((ref, foodItemId) async {
  final repository = ref.watch(favoritesRepositoryProvider);
  final result = await repository.isFavorite(foodItemId);
  if (result.error != null) {
    return false;
  }
  return result.isFavorite ?? false;
});

