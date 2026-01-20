import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/spacing.dart';
import '../../../../domain/entities/food_item.dart';
import '../../../../domain/entities/category.dart';
import '../../../widgets/cards/food_card.dart';
import '../../../widgets/cards/category_card.dart';
import '../../../widgets/loading/loading_indicator.dart';
import '../../../widgets/common/error_widget.dart';
import '../../home/providers/home_providers.dart';
import '../../food_detail/screens/food_detail_screen.dart';
import '../../food_detail/providers/food_detail_providers.dart';
import '../../favorites/providers/favorites_providers.dart';

/// Categories screen displaying food items filtered by category or search
class CategoriesScreen extends ConsumerStatefulWidget {
  const CategoriesScreen({
    super.key,
    this.categoryId,
    this.searchQuery,
  });

  final String? categoryId;
  final String? searchQuery;

  @override
  ConsumerState<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends ConsumerState<CategoriesScreen> {
  String? _selectedCategoryId;
  final ScrollController _scrollController = ScrollController();
  int _currentPage = 1;
  bool _isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    _selectedCategoryId = widget.categoryId;
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      _loadMore();
    }
  }

  void _loadMore() {
    if (!_isLoadingMore) {
      setState(() {
        _isLoadingMore = true;
        _currentPage++;
      });
      // In a real app, you'd implement pagination here
      Future.delayed(const Duration(milliseconds: 500), () {
        setState(() {
          _isLoadingMore = false;
        });
      });
    }
  }

  void _onCategorySelected(String? categoryId) {
    setState(() {
      _selectedCategoryId = categoryId;
      _currentPage = 1;
    });
  }

  void _onFoodItemTap(FoodItem foodItem) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FoodDetailScreen(foodItemId: foodItem.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categoriesAsync = ref.watch(categoriesProvider);
    final foodItemsAsync = ref.watch(
      foodItemsProvider((
        categoryId: _selectedCategoryId,
        searchQuery: widget.searchQuery,
        page: _currentPage,
      )),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.searchQuery != null
              ? 'Search Results'
              : widget.categoryId != null
                  ? 'Category'
                  : 'All Categories',
        ),
      ),
      body: Column(
        children: [
          // Category Filter Chips
          if (widget.searchQuery == null)
            categoriesAsync.when(
              data: (categories) => SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  itemCount: categories.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return CategoryChip(
                        category: const Category(
                          id: '',
                          name: 'All',
                          imageUrl: '',
                          description: '',
                        ),
                        isSelected: _selectedCategoryId == null,
                        onTap: () => _onCategorySelected(null),
                      );
                    }
                    final category = categories[index - 1];
                    return CategoryChip(
                      category: category,
                      isSelected: _selectedCategoryId == category.id,
                      onTap: () => _onCategorySelected(category.id),
                    );
                  },
                ),
              ),
              loading: () => const SizedBox(
                height: 60,
                child: Center(child: LoadingIndicator()),
              ),
              error: (error, stack) => const SizedBox.shrink(),
            ),

          // Food Items Grid
          Expanded(
            child: foodItemsAsync.when(
              data: (items) {
                if (items.isEmpty) {
                  return EmptyStateWidget(
                    message: widget.searchQuery != null
                        ? 'No items found for "${widget.searchQuery}"'
                        : 'No items in this category',
                    icon: Icons.search_off,
                  );
                }
                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(
                      foodItemsProvider((
                        categoryId: _selectedCategoryId,
                        searchQuery: widget.searchQuery,
                        page: 1,
                      )),
                    );
                  },
                  child: GridView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(AppSpacing.md),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: AppSpacing.md,
                      mainAxisSpacing: AppSpacing.md,
                    ),
                    itemCount: items.length + (_isLoadingMore ? 2 : 0),
                    itemBuilder: (context, index) {
                      if (index >= items.length) {
                        return const FoodCardShimmer();
                      }
                      final item = items[index];
                      return FoodCard(
                        foodItem: item,
                        onTap: () => _onFoodItemTap(item),
                        onFavoriteToggle: () {
                          ref
                              .read(favoritesNotifierProvider.notifier)
                              .toggleFavorite(item.id);
                        },
                        isFavorite: ref.watch(
                          isFavoriteProvider(item.id),
                        ).valueOrNull ?? false,
                      );
                    },
                  ),
                );
              },
              loading: () => GridView.builder(
                padding: const EdgeInsets.all(AppSpacing.md),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: AppSpacing.md,
                  mainAxisSpacing: AppSpacing.md,
                ),
                itemCount: 6,
                itemBuilder: (context, index) => const FoodCardShimmer(),
              ),
              error: (error, stack) => AppErrorWidget(
                message: 'Failed to load items',
                onRetry: () {
                  ref.invalidate(
                    foodItemsProvider((
                      categoryId: _selectedCategoryId,
                      searchQuery: widget.searchQuery,
                      page: 1,
                    )),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

