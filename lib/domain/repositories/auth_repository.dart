import '../entities/user.dart';
import '../../core/errors/failures.dart';

/// Abstract repository interface for authentication operations
abstract class AuthRepository {
  /// Get current authenticated user
  Future<({User? data, Failure? error})> getCurrentUser();

  /// Sign in with email and password
  Future<({User? data, Failure? error})> signIn({
    required String email,
    required String password,
  });

  /// Sign up with email and password
  Future<({User? data, Failure? error})> signUp({
    required String email,
    required String password,
    required String name,
    String? phoneNumber,
  });

  /// Sign out current user
  Future<({bool? success, Failure? error})> signOut();

  /// Check if user is authenticated
  Future<({bool? isAuthenticated, Failure? error})> isAuthenticated();
}

