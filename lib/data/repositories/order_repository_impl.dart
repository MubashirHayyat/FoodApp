import '../../domain/entities/order.dart';
import '../../domain/repositories/order_repository.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../core/errors/failures.dart';

/// Implementation of OrderRepository (mock implementation)
class OrderRepositoryImpl implements OrderRepository {
  OrderRepositoryImpl(this.cartRepository);

  final CartRepository cartRepository;
  final List<Order> _orders = [];

  @override
  Future<({List<Order>? data, Failure? error})> getOrders() async {
    try {
      // Return mock orders for demo
      return (data: _orders, error: null);
    } catch (e) {
      return (
        data: null,
        error: UnknownFailure('Failed to fetch orders: $e'),
      );
    }
  }

  @override
  Future<({Order? data, Failure? error})> createOrder({
    required List<String> cartItemIds,
  }) async {
    try {
      // Get cart items
      final cartResult = await cartRepository.getCartItems();
      if (cartResult.error != null || cartResult.data == null) {
        return (
          data: null,
          error: cartResult.error ?? UnknownFailure(),
        );
      }

      // Filter items by provided IDs
      final orderItems = cartResult.data!
          .where((item) => cartItemIds.contains(item.foodItem.id))
          .toList();

      if (orderItems.isEmpty) {
        return (
          data: null,
          error: ValidationFailure('No items selected for order'),
        );
      }

      // Calculate total
      final totalAmount = orderItems.fold(
        0.0,
        (sum, item) => sum + item.totalPrice,
      );

      // Create order
      final order = Order(
        id: 'order_${DateTime.now().millisecondsSinceEpoch}',
        items: orderItems,
        totalAmount: totalAmount,
        orderDate: DateTime.now(),
        status: 'completed',
      );

      _orders.insert(0, order);

      // Clear cart after order
      await cartRepository.clearCart();

      return (data: order, error: null);
    } catch (e) {
      return (
        data: null,
        error: UnknownFailure('Failed to create order: $e'),
      );
    }
  }
}

