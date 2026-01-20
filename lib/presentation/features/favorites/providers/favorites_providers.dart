import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../domain/repositories/favorites_repository.dart';
import '../../../../core/providers/providers.dart';

/// Favorites Notifier Provider
class FavoritesNotifier extends StateNotifier<Set<String>> {
  FavoritesNotifier(this.repository) : super({}) {
    _loadFavorites();
  }

  final FavoritesRepository repository;

  Future<void> _loadFavorites() async {
    final result = await repository.getFavorites();
    if (result.data != null) {
      state = result.data!.map((item) => item.id).toSet();
    }
  }

  Future<void> toggleFavorite(String foodItemId) async {
    final isCurrentlyFavorite = state.contains(foodItemId);
    
    if (isCurrentlyFavorite) {
      final result = await repository.removeFromFavorites(foodItemId);
      if (result.success == true) {
        state = {...state}..remove(foodItemId);
      }
    } else {
      final result = await repository.addToFavorites(foodItemId);
      if (result.success == true) {
        state = {...state, foodItemId};
      }
    }
  }
}

final favoritesNotifierProvider =
    StateNotifierProvider<FavoritesNotifier, Set<String>>((ref) {
  final repository = ref.watch(favoritesRepositoryProvider);
  return FavoritesNotifier(repository);
});

