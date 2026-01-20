import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../domain/entities/user.dart';
import '../../../../domain/repositories/auth_repository.dart';
import '../../../../core/providers/providers.dart';

/// Authentication State
class AuthState {
  const AuthState({
    this.user,
    this.isLoading = false,
    this.isAuthenticated = false,
  });

  final User? user;
  final bool isLoading;
  final bool isAuthenticated;

  AuthState copyWith({
    User? user,
    bool? isLoading,
    bool? isAuthenticated,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

/// Auth Notifier
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this.repository) : super(const AuthState()) {
    _checkAuthStatus();
  }

  final AuthRepository repository;

  Future<void> _checkAuthStatus() async {
    state = state.copyWith(isLoading: true);
    final result = await repository.isAuthenticated();
    if (result.isAuthenticated == true) {
      final userResult = await repository.getCurrentUser();
      state = AuthState(
        user: userResult.data,
        isLoading: false,
        isAuthenticated: true,
      );
    } else {
      state = const AuthState(isLoading: false, isAuthenticated: false);
    }
  }

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true);
    final result = await repository.signIn(
      email: email,
      password: password,
    );

    if (result.data != null) {
      state = AuthState(
        user: result.data,
        isLoading: false,
        isAuthenticated: true,
      );
      return true;
    } else {
      state = state.copyWith(isLoading: false);
      return false;
    }
  }

  Future<bool> signUp({
    required String email,
    required String password,
    required String name,
    String? phoneNumber,
  }) async {
    state = state.copyWith(isLoading: true);
    final result = await repository.signUp(
      email: email,
      password: password,
      name: name,
      phoneNumber: phoneNumber,
    );

    if (result.data != null) {
      state = AuthState(
        user: result.data,
        isLoading: false,
        isAuthenticated: true,
      );
      return true;
    } else {
      state = state.copyWith(isLoading: false);
      return false;
    }
  }

  Future<void> signOut() async {
    state = state.copyWith(isLoading: true);
    await repository.signOut();
    state = const AuthState(isLoading: false, isAuthenticated: false);
  }

  Future<void> refreshUser() async {
    final result = await repository.getCurrentUser();
    if (result.data != null) {
      state = state.copyWith(user: result.data);
    }
  }
}

/// Auth Notifier Provider
final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthNotifier(repository);
});

/// Current User Provider
final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authNotifierProvider).user;
});

/// Is Authenticated Provider
final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authNotifierProvider).isAuthenticated;
});

