import '../entities/cart_item.dart';
import '../../core/errors/failures.dart';

/// Abstract repository interface for cart operations
abstract class CartRepository {
  /// Get all items in the cart
  Future<({List<CartItem>? data, Failure? error})> getCartItems();

  /// Add item to cart
  Future<({bool? success, Failure? error})> addToCart({
    required String foodItemId,
    int quantity = 1,
  });

  /// Remove item from cart
  Future<({bool? success, Failure? error})> removeFromCart(String foodItemId);

  /// Update item quantity in cart
  Future<({bool? success, Failure? error})> updateQuantity({
    required String foodItemId,
    required int quantity,
  });

  /// Clear all items from cart
  Future<({bool? success, Failure? error})> clearCart();

  /// Get total cart amount
  Future<({double? total, Failure? error})> getCartTotal();
}

