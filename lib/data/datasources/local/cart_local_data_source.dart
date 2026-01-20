import 'package:hive_flutter/hive_flutter.dart';
import '../../../domain/entities/cart_item.dart';
import '../../../domain/entities/food_item.dart';
import '../../../core/constants/app_constants.dart';

/// Local data source for cart operations using Hive
abstract class CartLocalDataSource {
  Future<List<CartItem>> getCartItems();
  Future<void> addToCart({required String foodItemId, int quantity = 1});
  Future<void> removeFromCart(String foodItemId);
  Future<void> updateQuantity({required String foodItemId, required int quantity});
  Future<void> clearCart();
  Future<double> getCartTotal();
}

/// Implementation of CartLocalDataSource using Hive
class CartLocalDataSourceImpl implements CartLocalDataSource {
  Box? _cartBox;

  /// Initialize the cart box
  Future<void> init() async {
    _cartBox = await Hive.openBox(AppConstants.cartKey);
  }

  @override
  Future<List<CartItem>> getCartItems() async {
    if (_cartBox == null) await init();
    final List<CartItem> items = [];
    for (var key in _cartBox!.keys) {
      final data = _cartBox!.get(key) as Map<dynamic, dynamic>?;
      if (data != null) {
        // Note: In a real app, you'd fetch the FoodItem from repository
        // For now, we'll store minimal data and reconstruct
        final foodItem = FoodItem(
          id: data['foodItemId'] as String,
          name: data['name'] as String,
          category: data['category'] as String,
          imageUrl: data['imageUrl'] as String,
          price: (data['price'] as num).toDouble(),
          description: data['description'] as String,
          rating: (data['rating'] as num).toDouble(),
          availability: data['availability'] as bool,
        );
        items.add(CartItem(
          foodItem: foodItem,
          quantity: data['quantity'] as int,
        ));
      }
    }
    return items;
  }

  /// Add to cart with full food item data
  Future<void> addToCartWithItem({
    required FoodItem foodItem,
    int quantity = 1,
  }) async {
    if (_cartBox == null) await init();
    final existing = _cartBox!.get(foodItem.id) as Map<dynamic, dynamic>?;
    if (existing != null) {
      final currentQuantity = existing['quantity'] as int;
      await _cartBox!.put(foodItem.id, {
        'foodItemId': foodItem.id,
        'name': foodItem.name,
        'category': foodItem.category,
        'imageUrl': foodItem.imageUrl,
        'price': foodItem.price,
        'description': foodItem.description,
        'rating': foodItem.rating,
        'availability': foodItem.availability,
        'quantity': currentQuantity + quantity,
      });
    } else {
      await _cartBox!.put(foodItem.id, {
        'foodItemId': foodItem.id,
        'name': foodItem.name,
        'category': foodItem.category,
        'imageUrl': foodItem.imageUrl,
        'price': foodItem.price,
        'description': foodItem.description,
        'rating': foodItem.rating,
        'availability': foodItem.availability,
        'quantity': quantity,
      });
    }
  }

  @override
  Future<void> addToCart({
    required String foodItemId,
    int quantity = 1,
  }) async {
    if (_cartBox == null) await init();
    // This method is kept for compatibility but should use addToCartWithItem
    final existing = _cartBox!.get(foodItemId) as Map<dynamic, dynamic>?;
    if (existing != null) {
      final currentQuantity = existing['quantity'] as int;
      await _cartBox!.put(foodItemId, {
        ...Map<String, dynamic>.from(existing),
        'quantity': currentQuantity + quantity,
      });
    } else {
      await _cartBox!.put(foodItemId, {
        'foodItemId': foodItemId,
        'quantity': quantity,
      });
    }
  }

  @override
  Future<void> removeFromCart(String foodItemId) async {
    if (_cartBox == null) await init();
    await _cartBox!.delete(foodItemId);
  }

  @override
  Future<void> updateQuantity({
    required String foodItemId,
    required int quantity,
  }) async {
    if (_cartBox == null) await init();
    final existing = _cartBox!.get(foodItemId) as Map<dynamic, dynamic>?;
    if (existing != null) {
      await _cartBox!.put(foodItemId, {
        ...Map<String, dynamic>.from(existing),
        'quantity': quantity,
      });
    }
  }

  @override
  Future<void> clearCart() async {
    if (_cartBox == null) await init();
    await _cartBox!.clear();
  }

  @override
  Future<double> getCartTotal() async {
    final items = await getCartItems();
    return items.fold<double>(0.0, (sum, item) => sum + item.totalPrice);
  }
}

