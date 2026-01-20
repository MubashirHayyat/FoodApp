import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../domain/entities/food_item.dart';
import '../../../domain/entities/category.dart';
import '../../models/food_item_model.dart';
import '../../models/category_model.dart';

/// Remote data source for food-related data (using mock JSON)
abstract class FoodRemoteDataSource {
  Future<List<Category>> getCategories();
  Future<List<FoodItem>> getFoodItems({
    String? categoryId,
    String? searchQuery,
    int page,
    int limit,
  });
  Future<FoodItem> getFoodItemById(String id);
  Future<List<FoodItem>> getFeaturedItems({int limit});
}

/// Implementation of FoodRemoteDataSource using mock JSON data
class FoodRemoteDataSourceImpl implements FoodRemoteDataSource {
  @override
  Future<List<Category>> getCategories() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/mock_categories.json',
      );
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList
          .map((json) => CategoryModel.fromJson(json).toEntity())
          .toList();
    } catch (e) {
      throw Exception('Failed to load categories: $e');
    }
  }

  @override
  Future<List<FoodItem>> getFoodItems({
    String? categoryId,
    String? searchQuery,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/mock_food_items.json',
      );
      final List<dynamic> jsonList = json.decode(jsonString);
      List<FoodItem> items = jsonList
          .map((json) => FoodItemModel.fromJson(json).toEntity())
          .toList();

      // Filter by category if provided
      if (categoryId != null) {
        items = items.where((item) => item.category == categoryId).toList();
      }

      // Filter by search query if provided
      if (searchQuery != null && searchQuery.isNotEmpty) {
        final query = searchQuery.toLowerCase();
        items = items
            .where((item) =>
                item.name.toLowerCase().contains(query) ||
                item.description.toLowerCase().contains(query))
            .toList();
      }

      // Pagination
      final startIndex = (page - 1) * limit;
      final endIndex = startIndex + limit;
      if (startIndex >= items.length) {
        return [];
      }
      return items.sublist(
        startIndex,
        endIndex > items.length ? items.length : endIndex,
      );
    } catch (e) {
      throw Exception('Failed to load food items: $e');
    }
  }

  @override
  Future<FoodItem> getFoodItemById(String id) async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/mock_food_items.json',
      );
      final List<dynamic> jsonList = json.decode(jsonString);
      final item = jsonList
          .map((json) => FoodItemModel.fromJson(json).toEntity())
          .firstWhere((item) => item.id == id);
      return item;
    } catch (e) {
      throw Exception('Failed to load food item: $e');
    }
  }

  @override
  Future<List<FoodItem>> getFeaturedItems({int limit = 5}) async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/mock_food_items.json',
      );
      final List<dynamic> jsonList = json.decode(jsonString);
      final items = jsonList
          .map((json) => FoodItemModel.fromJson(json).toEntity())
          .toList();

      // Sort by rating and return top items
      items.sort((a, b) => b.rating.compareTo(a.rating));
      return items.take(limit).toList();
    } catch (e) {
      throw Exception('Failed to load featured items: $e');
    }
  }
}

