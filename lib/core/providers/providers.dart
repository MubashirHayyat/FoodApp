import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/remote/food_remote_data_source.dart';
import '../../data/datasources/local/cart_local_data_source.dart';
import '../../data/datasources/local/favorites_local_data_source.dart';
import '../../data/repositories/food_repository_impl.dart';
import '../../data/repositories/cart_repository_impl.dart';
import '../../data/repositories/favorites_repository_impl.dart';
import '../../data/repositories/order_repository_impl.dart';
import '../../domain/repositories/food_repository.dart';
import '../../domain/repositories/cart_repository.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../../domain/repositories/order_repository.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../data/datasources/local/auth_local_data_source.dart';
import '../../data/repositories/auth_repository_impl.dart';

/// Food Remote Data Source Provider
final foodRemoteDataSourceProvider = Provider<FoodRemoteDataSource>((ref) {
  return FoodRemoteDataSourceImpl();
});

/// Cart Local Data Source Provider
final cartLocalDataSourceProvider = Provider<CartLocalDataSource>((ref) {
  final dataSource = CartLocalDataSourceImpl();
  // Initialize the cart box asynchronously
  dataSource.init().catchError((error) {
    // Handle initialization error silently
    // In production, you might want to log this
  });
  return dataSource;
});

/// Favorites Local Data Source Provider
final favoritesLocalDataSourceProvider = Provider<FavoritesLocalDataSource>((ref) {
  return FavoritesLocalDataSourceImpl();
});

/// Food Repository Provider
final foodRepositoryProvider = Provider<FoodRepository>((ref) {
  final remoteDataSource = ref.watch(foodRemoteDataSourceProvider);
  return FoodRepositoryImpl(remoteDataSource);
});

/// Cart Repository Provider
final cartRepositoryProvider = Provider<CartRepository>((ref) {
  final localDataSource = ref.watch(cartLocalDataSourceProvider);
  final foodRepository = ref.watch(foodRepositoryProvider);
  return CartRepositoryImpl(localDataSource, foodRepository);
});

/// Favorites Repository Provider
final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  final localDataSource = ref.watch(favoritesLocalDataSourceProvider);
  final foodRepository = ref.watch(foodRepositoryProvider);
  return FavoritesRepositoryImpl(localDataSource, foodRepository);
});

/// Order Repository Provider
final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  final cartRepository = ref.watch(cartRepositoryProvider);
  return OrderRepositoryImpl(cartRepository);
});

/// Auth Local Data Source Provider
final authLocalDataSourceProvider = Provider<AuthLocalDataSource>((ref) {
  return AuthLocalDataSourceImpl();
});

/// Auth Repository Provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final localDataSource = ref.watch(authLocalDataSourceProvider);
  return AuthRepositoryImpl(localDataSource);
});
