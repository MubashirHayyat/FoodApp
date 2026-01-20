import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/spacing.dart';
import '../../../../domain/entities/food_item.dart';
import '../../../../domain/entities/category.dart';
import '../../../widgets/common/search_bar.dart';
import '../../../widgets/cards/food_card.dart';
import '../../../widgets/cards/category_card.dart';
import '../../../widgets/loading/loading_indicator.dart';
import '../../../widgets/common/error_widget.dart';
import '../providers/home_providers.dart';
import '../../food_detail/screens/food_detail_screen.dart';
import '../../food_detail/providers/food_detail_providers.dart';
import '../../categories/screens/categories_screen.dart';
import '../../favorites/providers/favorites_providers.dart';

/// Home screen displaying categories, featured items, and search
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    ref.read(searchQueryProvider.notifier).state = query;
  }

  void _onCategorySelected(Category category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CategoriesScreen(categoryId: category.id),
      ),
    );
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
    final featuredItemsAsync = ref.watch(featuredItemsProvider);
    final searchQuery = ref.watch(searchQueryProvider);

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(categoriesProvider);
            ref.invalidate(featuredItemsProvider);
          },
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Food App',
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                              Text(
                                'Delicious food delivered',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                          IconButton(
                            icon: const Icon(Icons.shopping_cart_outlined),
                            onPressed: () {
                              // Navigate to cart - handled by bottom nav
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AppSearchBar(
                        controller: _searchController,
                        onChanged: _onSearchChanged,
                        onSubmitted: (query) {
                          if (query.isNotEmpty) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CategoriesScreen(
                                  searchQuery: query,
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // Categories Section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                        ),
                        child: Text(
                          'Categories',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      categoriesAsync.when(
                        data: (categories) => SizedBox(
                          height: 200,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                            ),
                            itemCount: categories.length,
                            itemBuilder: (context, index) {
                              final category = categories[index];
                              return SizedBox(
                                width: 160,
                                child: CategoryCard(
                                  category: category,
                                  onTap: () => _onCategorySelected(category),
                                ),
                              );
                            },
                          ),
                        ),
                        loading: () => SizedBox(
                          height: 200,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                            ),
                            itemCount: 3,
                            itemBuilder: (context, index) => const SizedBox(
                              width: 160,
                              child: CategoryCardShimmer(),
                            ),
                          ),
                        ),
                        error: (error, stack) => Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: AppErrorWidget(
                            message: 'Failed to load categories',
                            onRetry: () {
                              ref.invalidate(categoriesProvider);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Featured Items Section
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Featured Items',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const CategoriesScreen(),
                                  ),
                                );
                              },
                              child: const Text('See All'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      featuredItemsAsync.when(
                        data: (items) => SizedBox(
                          height: 280,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                            ),
                            itemCount: items.length,
                            itemBuilder: (context, index) {
                              final item = items[index];
                              return SizedBox(
                                width: 220,
                                child: FoodCard(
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
                                ),
                              );
                            },
                          ),
                        ),
                        loading: () => SizedBox(
                          height: 280,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                            ),
                            itemCount: 3,
                            itemBuilder: (context, index) => const SizedBox(
                              width: 220,
                              child: FoodCardShimmer(),
                            ),
                          ),
                        ),
                        error: (error, stack) => Padding(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          child: AppErrorWidget(
                            message: 'Failed to load featured items',
                            onRetry: () {
                              ref.invalidate(featuredItemsProvider);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // All Items Grid (if no search query)
              if (searchQuery.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'All Items',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        ref.watch(
                          foodItemsProvider((
                            categoryId: null,
                            searchQuery: null,
                            page: 1,
                          )),
                        ).when(
                          data: (items) => GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.75,
                              crossAxisSpacing: AppSpacing.md,
                              mainAxisSpacing: AppSpacing.md,
                            ),
                            itemCount: items.length,
                            itemBuilder: (context, index) {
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
                          loading: () => GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.75,
                              crossAxisSpacing: AppSpacing.md,
                              mainAxisSpacing: AppSpacing.md,
                            ),
                            itemCount: 4,
                            itemBuilder: (context, index) =>
                                const FoodCardShimmer(),
                          ),
                          error: (error, stack) => AppErrorWidget(
                            message: 'Failed to load items',
                            onRetry: () {
                              ref.invalidate(
                                foodItemsProvider((
                                  categoryId: null,
                                  searchQuery: null,
                                  page: 1,
                                )),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

