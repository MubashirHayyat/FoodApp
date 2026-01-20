import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../domain/repositories/food_repository.dart';
import '../../core/errors/failures.dart';
import '../datasources/local/cart_local_data_source.dart';

/// Implementation of CartRepository
class CartRepositoryImpl implements CartRepository {
  CartRepositoryImpl(
    this.localDataSource,
    this.foodRepository,
  );

  final CartLocalDataSource localDataSource;
  final FoodRepository foodRepository;

  @override
  Future<({List<CartItem>? data, Failure? error})> getCartItems() async {
    try {
      final items = await localDataSource.getCartItems();
      return (data: items, error: null);
    } catch (e) {
      return (
        data: null,
        error: CacheFailure('Failed to fetch cart items: $e'),
      );
    }
  }

  @override
  Future<({bool? success, Failure? error})> addToCart({
    required String foodItemId,
    int quantity = 1,
  }) async {
    try {
      // First, get the food item to store full data
      final foodItemResult = await foodRepository.getFoodItemById(foodItemId);
      if (foodItemResult.error != null || foodItemResult.data == null) {
        return (
          success: null,
          error: foodItemResult.error ?? UnknownFailure(),
        );
      }

      // Check if item already exists in cart
      final cartItemsResult = await getCartItems();
      if (cartItemsResult.error != null) {
        return (
          success: null,
          error: cartItemsResult.error ?? UnknownFailure(),
        );
      }

      // Find existing item without throwing exception
      CartItem? existingItem;
      if (cartItemsResult.data != null && cartItemsResult.data!.isNotEmpty) {
        final matchingItems = cartItemsResult.data!.where(
          (item) => item.foodItem.id == foodItemId,
        );
        if (matchingItems.isNotEmpty) {
          existingItem = matchingItems.first;
        }
      }

      if (existingItem != null) {
        // Update quantity for existing item
        await localDataSource.updateQuantity(
          foodItemId: foodItemId,
          quantity: existingItem.quantity + quantity,
        );
      } else {
        // Add new item - store full food item data
        if (localDataSource is CartLocalDataSourceImpl) {
          await (localDataSource as CartLocalDataSourceImpl)
              .addToCartWithItem(
            foodItem: foodItemResult.data!,
            quantity: quantity,
          );
        } else {
          await localDataSource.addToCart(
            foodItemId: foodItemId,
            quantity: quantity,
          );
        }
      }

      return (success: true, error: null);
    } catch (e) {
      return (
        success: null,
        error: CacheFailure('Failed to add to cart: $e'),
      );
    }
  }

  @override
  Future<({bool? success, Failure? error})> removeFromCart(
    String foodItemId,
  ) async {
    try {
      await localDataSource.removeFromCart(foodItemId);
      return (success: true, error: null);
    } catch (e) {
      return (
        success: null,
        error: CacheFailure('Failed to remove from cart: $e'),
      );
    }
  }

  @override
  Future<({bool? success, Failure? error})> updateQuantity({
    required String foodItemId,
    required int quantity,
  }) async {
    try {
      if (quantity <= 0) {
        await localDataSource.removeFromCart(foodItemId);
      } else {
        await localDataSource.updateQuantity(
          foodItemId: foodItemId,
          quantity: quantity,
        );
      }
      return (success: true, error: null);
    } catch (e) {
      return (
        success: null,
        error: CacheFailure('Failed to update quantity: $e'),
      );
    }
  }

  @override
  Future<({bool? success, Failure? error})> clearCart() async {
    try {
      await localDataSource.clearCart();
      return (success: true, error: null);
    } catch (e) {
      return (
        success: null,
        error: CacheFailure('Failed to clear cart: $e'),
      );
    }
  }

  @override
  Future<({double? total, Failure? error})> getCartTotal() async {
    try {
      final total = await localDataSource.getCartTotal();
      return (total: total, error: null);
    } catch (e) {
      return (
        total: null,
        error: CacheFailure('Failed to get cart total: $e'),
      );
    }
  }
}

