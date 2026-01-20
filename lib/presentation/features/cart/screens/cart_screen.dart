import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../widgets/loading/loading_indicator.dart';
import '../../../widgets/common/error_widget.dart';
import '../providers/cart_providers.dart';
import '../../../../core/providers/providers.dart';
import '../../../../domain/repositories/cart_repository.dart';
import '../../order/screens/checkout_screen.dart';

/// Cart screen displaying all items in the shopping cart
class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  Future<void> _removeItem(
    BuildContext context,
    CartRepository repository,
    String foodItemId,
  ) async {
    final result = await repository.removeFromCart(foodItemId);
    if (context.mounted) {
      if (result.success == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Item removed from cart'),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    }
  }

  Future<void> _updateQuantity(
    BuildContext context,
    CartRepository repository,
    String foodItemId,
    int quantity,
  ) async {
    final result = await repository.updateQuantity(
      foodItemId: foodItemId,
      quantity: quantity,
    );
    if (context.mounted && result.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result.error?.message ?? 'Failed to update quantity'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItemsAsync = ref.watch(cartItemsProvider);
    final cartTotalAsync = ref.watch(cartTotalProvider);
    final repository = ref.read(cartRepositoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Cart'),
      ),
      body: cartItemsAsync.when(
        data: (items) {
          if (items.isEmpty) {
            return const EmptyStateWidget(
              message: 'Your cart is empty',
              icon: Icons.shopping_cart_outlined,
            );
          }

          return Column(
            children: [
              // Cart Items List
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(cartItemsProvider);
                    ref.invalidate(cartTotalProvider);
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final cartItem = items[index];
                      final foodItem = cartItem.foodItem;

                      return Card(
                        margin: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Image
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: CachedNetworkImage(
                                  imageUrl: foodItem.imageUrl,
                                  width: 100,
                                  height: 100,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Container(
                                    width: 100,
                                    height: 100,
                                    color: Colors.grey[300],
                                    child: const Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Container(
                                    width: 100,
                                    height: 100,
                                    color: Colors.grey[300],
                                    child: const Icon(Icons.error),
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),

                              // Details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      foodItem.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: AppSpacing.xs),
                                    Text(
                                      '\$${foodItem.price.toStringAsFixed(2)}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: AppColors.primary,
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    const SizedBox(height: AppSpacing.sm),

                                    // Quantity Controls
                                    Row(
                                      children: [
                                        IconButton(
                                          onPressed: cartItem.quantity > 1
                                              ? () => _updateQuantity(
                                                    context,
                                                    repository,
                                                    foodItem.id,
                                                    cartItem.quantity - 1,
                                                  )
                                              : null,
                                          icon: const Icon(Icons.remove_circle),
                                          iconSize: 24,
                                        ),
                                        Text(
                                          '${cartItem.quantity}',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium,
                                        ),
                                        IconButton(
                                          onPressed: () => _updateQuantity(
                                                context,
                                                repository,
                                                foodItem.id,
                                                cartItem.quantity + 1,
                                              ),
                                          icon: const Icon(Icons.add_circle),
                                          iconSize: 24,
                                        ),
                                        const Spacer(),
                                        Text(
                                          '\$${cartItem.totalPrice.toStringAsFixed(2)}',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              // Remove Button
                              IconButton(
                                onPressed: () => _removeItem(
                                  context,
                                  repository,
                                  foodItem.id,
                                ),
                                icon: const Icon(Icons.delete_outline),
                                color: AppColors.error,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              // Total and Checkout
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    cartTotalAsync.when(
                      data: (total) => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(
                            '\$${total.toStringAsFixed(2)}',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                      loading: () => const LoadingIndicator(),
                      error: (_, __) => const Text('Error calculating total'),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CheckoutScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.md,
                          ),
                        ),
                        child: const Text('Proceed to Checkout'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: LoadingIndicator()),
        error: (error, stack) => AppErrorWidget(
          message: 'Failed to load cart items',
          onRetry: () {
            ref.invalidate(cartItemsProvider);
            ref.invalidate(cartTotalProvider);
          },
        ),
      ),
    );
  }
}

