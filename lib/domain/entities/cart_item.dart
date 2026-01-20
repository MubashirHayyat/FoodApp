import 'package:equatable/equatable.dart';
import 'food_item.dart';

/// Cart item entity representing an item in the shopping cart
class CartItem extends Equatable {
  const CartItem({
    required this.foodItem,
    required this.quantity,
  });

  final FoodItem foodItem;
  final int quantity;

  /// Calculate total price for this cart item
  double get totalPrice => foodItem.price * quantity;

  @override
  List<Object> get props => [foodItem, quantity];

  /// Create a copy with updated fields
  CartItem copyWith({
    FoodItem? foodItem,
    int? quantity,
  }) {
    return CartItem(
      foodItem: foodItem ?? this.foodItem,
      quantity: quantity ?? this.quantity,
    );
  }
}

