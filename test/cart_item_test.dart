import 'package:flutter_test/flutter_test.dart';
import 'package:food_app/domain/entities/cart_item.dart';
import 'package:food_app/domain/entities/food_item.dart';

void main() {
  group('CartItem Entity Tests', () {
    test('should calculate total price correctly', () {
      // Arrange
      const foodItem = FoodItem(
        id: 'food_1',
        name: 'Test Burger',
        category: 'cat_1',
        imageUrl: 'https://example.com/image.jpg',
        price: 12.99,
        description: 'A delicious burger',
        rating: 4.5,
        availability: true,
      );

      const cartItem = CartItem(
        foodItem: foodItem,
        quantity: 3,
      );

      // Act & Assert
      expect(cartItem.totalPrice, 12.99 * 3);
      expect(cartItem.totalPrice, 38.97);
    });

    test('should create a copy with updated quantity', () {
      // Arrange
      const foodItem = FoodItem(
        id: 'food_1',
        name: 'Test Burger',
        category: 'cat_1',
        imageUrl: 'https://example.com/image.jpg',
        price: 12.99,
        description: 'A delicious burger',
        rating: 4.5,
        availability: true,
      );

      const originalCartItem = CartItem(
        foodItem: foodItem,
        quantity: 2,
      );

      // Act
      final updatedCartItem = originalCartItem.copyWith(quantity: 5);

      // Assert
      expect(updatedCartItem.quantity, 5);
      expect(updatedCartItem.foodItem, originalCartItem.foodItem);
      expect(updatedCartItem.totalPrice, 12.99 * 5);
    });
  });
}

