import '../entities/order.dart';
import '../../core/errors/failures.dart';

/// Abstract repository interface for order operations
abstract class OrderRepository {
  /// Get all past orders
  Future<({List<Order>? data, Failure? error})> getOrders();

  /// Create a new order
  Future<({Order? data, Failure? error})> createOrder({
    required List<String> cartItemIds,
  });
}

