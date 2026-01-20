import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../domain/entities/order.dart';
import '../../../../core/providers/providers.dart';

/// Orders Provider
final ordersProvider = FutureProvider<List<Order>>((ref) async {
  final repository = ref.watch(orderRepositoryProvider);
  final result = await repository.getOrders();
  if (result.error != null) {
    throw result.error!;
  }
  return result.data ?? [];
});

