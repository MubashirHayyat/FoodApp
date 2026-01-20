import 'package:equatable/equatable.dart';
import 'cart_item.dart';

/// Order entity representing a past order
class Order extends Equatable {
  const Order({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.orderDate,
    required this.status,
  });

  final String id;
  final List<CartItem> items;
  final double totalAmount;
  final DateTime orderDate;
  final String status; // e.g., 'completed', 'pending', 'cancelled'

  @override
  List<Object> get props => [id, items, totalAmount, orderDate, status];
}

