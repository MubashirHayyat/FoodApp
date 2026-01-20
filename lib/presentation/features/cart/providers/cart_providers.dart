import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../domain/entities/cart_item.dart';
import '../../../../core/providers/providers.dart';

/// Cart Items Provider
final cartItemsProvider =
    FutureProvider<List<CartItem>>((ref) async {
  final repository = ref.watch(cartRepositoryProvider);
  final result = await repository.getCartItems();
  if (result.error != null) {
    throw result.error!;
  }
  return result.data ?? [];
});

/// Cart Total Provider
final cartTotalProvider = FutureProvider<double>((ref) async {
  final repository = ref.watch(cartRepositoryProvider);
  final result = await repository.getCartTotal();
  if (result.error != null) {
    throw result.error!;
  }
  return result.total ?? 0.0;
});

/// Cart Item Count Provider
final cartItemCountProvider = FutureProvider<int>((ref) async {
  final items = await ref.watch(cartItemsProvider.future);
  return items.fold<int>(0, (sum, item) => sum + item.quantity);
});

