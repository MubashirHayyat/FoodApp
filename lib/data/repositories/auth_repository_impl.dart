import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../core/errors/failures.dart';
import '../datasources/local/auth_local_data_source.dart';

/// Implementation of AuthRepository (mock implementation)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this.localDataSource);

  final AuthLocalDataSource localDataSource;

  // Mock users database (in real app, this would be an API)
  static final Map<String, Map<String, dynamic>> _mockUsers = {
    'user@example.com': {
      'id': 'user_1',
      'email': 'user@example.com',
      'password': 'password123', // In real app, this would be hashed
      'name': 'John Doe',
      'phoneNumber': '+1234567890',
    },
    'demo@example.com': {
      'id': 'user_2',
      'email': 'demo@example.com',
      'password': 'demo123',
      'name': 'Demo User',
      'phoneNumber': null,
    },
  };

  @override
  Future<({User? data, Failure? error})> getCurrentUser() async {
    try {
      final user = await localDataSource.getCurrentUser();
      return (data: user, error: null);
    } catch (e) {
      return (
        data: null,
        error: CacheFailure('Failed to get current user: $e'),
      );
    }
  }

  @override
  Future<({User? data, Failure? error})> signIn({
    required String email,
    required String password,
  }) async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      final userData = _mockUsers[email.toLowerCase()];
      if (userData == null || userData['password'] != password) {
        return (
          data: null,
          error: ValidationFailure('Invalid email or password'),
        );
      }

      final user = User(
        id: userData['id'] as String,
        email: userData['email'] as String,
        name: userData['name'] as String,
        phoneNumber: userData['phoneNumber'] as String?,
      );

      await localDataSource.saveUser(user);
      return (data: user, error: null);
    } catch (e) {
      return (
        data: null,
        error: UnknownFailure('Failed to sign in: $e'),
      );
    }
  }

  @override
  Future<({User? data, Failure? error})> signUp({
    required String email,
    required String password,
    required String name,
    String? phoneNumber,
  }) async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      final emailLower = email.toLowerCase();
      if (_mockUsers.containsKey(emailLower)) {
        return (
          data: null,
          error: ValidationFailure('Email already registered'),
        );
      }

      if (password.length < 6) {
        return (
          data: null,
          error: ValidationFailure('Password must be at least 6 characters'),
        );
      }

      final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
      final user = User(
        id: userId,
        email: email,
        name: name,
        phoneNumber: phoneNumber,
      );

      // Save to mock database
      _mockUsers[emailLower] = {
        'id': userId,
        'email': email,
        'password': password,
        'name': name,
        'phoneNumber': phoneNumber,
      };

      await localDataSource.saveUser(user);
      return (data: user, error: null);
    } catch (e) {
      return (
        data: null,
        error: UnknownFailure('Failed to sign up: $e'),
      );
    }
  }

  @override
  Future<({bool? success, Failure? error})> signOut() async {
    try {
      await localDataSource.clearUser();
      return (success: true, error: null);
    } catch (e) {
      return (
        success: null,
        error: CacheFailure('Failed to sign out: $e'),
      );
    }
  }

  @override
  Future<({bool? isAuthenticated, Failure? error})> isAuthenticated() async {
    try {
      final isAuth = await localDataSource.isUserLoggedIn();
      return (isAuthenticated: isAuth, error: null);
    } catch (e) {
      return (
        isAuthenticated: null,
        error: CacheFailure('Failed to check authentication: $e'),
      );
    }
  }
}

