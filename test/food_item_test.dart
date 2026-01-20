import 'package:flutter_test/flutter_test.dart';
import 'package:food_app/domain/entities/food_item.dart';

void main() {
  group('FoodItem Entity Tests', () {
    test('should create a FoodItem with all properties', () {
      // Arrange & Act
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

      // Assert
      expect(foodItem.id, 'food_1');
      expect(foodItem.name, 'Test Burger');
      expect(foodItem.category, 'cat_1');
      expect(foodItem.imageUrl, 'https://example.com/image.jpg');
      expect(foodItem.price, 12.99);
      expect(foodItem.description, 'A delicious burger');
      expect(foodItem.rating, 4.5);
      expect(foodItem.availability, true);
    });

    test('should create a copy with updated fields', () {
      // Arrange
      const originalFoodItem = FoodItem(
        id: 'food_1',
        name: 'Test Burger',
        category: 'cat_1',
        imageUrl: 'https://example.com/image.jpg',
        price: 12.99,
        description: 'A delicious burger',
        rating: 4.5,
        availability: true,
      );

      // Act
      final updatedFoodItem = originalFoodItem.copyWith(
        price: 15.99,
        availability: false,
      );

      // Assert
      expect(updatedFoodItem.id, originalFoodItem.id);
      expect(updatedFoodItem.name, originalFoodItem.name);
      expect(updatedFoodItem.price, 15.99);
      expect(updatedFoodItem.availability, false);
      expect(updatedFoodItem.rating, originalFoodItem.rating);
    });

    test('should compare FoodItems correctly', () {
      // Arrange
      const foodItem1 = FoodItem(
        id: 'food_1',
        name: 'Test Burger',
        category: 'cat_1',
        imageUrl: 'https://example.com/image.jpg',
        price: 12.99,
        description: 'A delicious burger',
        rating: 4.5,
        availability: true,
      );

      const foodItem2 = FoodItem(
        id: 'food_1',
        name: 'Test Burger',
        category: 'cat_1',
        imageUrl: 'https://example.com/image.jpg',
        price: 12.99,
        description: 'A delicious burger',
        rating: 4.5,
        availability: true,
      );

      const foodItem3 = FoodItem(
        id: 'food_2',
        name: 'Test Pizza',
        category: 'cat_2',
        imageUrl: 'https://example.com/pizza.jpg',
        price: 14.99,
        description: 'A delicious pizza',
        rating: 4.7,
        availability: true,
      );

      // Assert
      expect(foodItem1, foodItem2);
      expect(foodItem1, isNot(foodItem3));
    });
  });
}

