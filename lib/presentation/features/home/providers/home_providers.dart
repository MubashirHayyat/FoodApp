import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../domain/entities/food_item.dart';
import '../../../../domain/entities/category.dart';
import '../../../../core/providers/providers.dart';

/// Categories Provider
final categoriesProvider =
    FutureProvider<List<Category>>((ref) async {
  final repository = ref.watch(foodRepositoryProvider);
  final result = await repository.getCategories();
  if (result.error != null) {
    throw result.error!;
  }
  return result.data ?? [];
});

/// Featured Items Provider
final featuredItemsProvider =
    FutureProvider<List<FoodItem>>((ref) async {
  final repository = ref.watch(foodRepositoryProvider);
  final result = await repository.getFeaturedItems(limit: 5);
  if (result.error != null) {
    throw result.error!;
  }
  return result.data ?? [];
});

/// Selected Category Provider
final selectedCategoryProvider = StateProvider<String?>((ref) => null);

/// Search Query Provider
final searchQueryProvider = StateProvider<String>((ref) => '');

/// Food Items Provider (with filters)
final foodItemsProvider = FutureProvider.family<List<FoodItem>, ({
  String? categoryId,
  String? searchQuery,
  int page,
})>((ref, params) async {
  final repository = ref.watch(foodRepositoryProvider);
  final result = await repository.getFoodItems(
    categoryId: params.categoryId,
    searchQuery: params.searchQuery,
    page: params.page,
    limit: 20,
  );
  if (result.error != null) {
    throw result.error!;
  }
  return result.data ?? [];
});

