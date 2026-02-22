import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/user_model.dart';
import '../../data/models/auth_request.dart';
import '../../data/repositories/auth_repository.dart';
import 'providers.dart';

// Auth State
sealed class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AuthState {
  final User user;
  const AuthAuthenticated(this.user);
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
}

// Auth Notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final IAuthRepository _authRepository;

  AuthNotifier(this._authRepository) : super(const AuthInitial());

  Future<void> checkAuthStatus() async {
    state = const AuthLoading();
    try {
      final user = await _authRepository.getCurrentUser();
      if (user != null) {
        state = AuthAuthenticated(user);
      } else {
        state = const AuthUnauthenticated();
      }
    } catch (e) {
      state = const AuthUnauthenticated();
    }
  }

  Future<void> login(String email, String password, UserRole role) async {
    state = const AuthLoading();
    
    // Demo credentials check
    final isDemoEmail = email.endsWith('@oros.com');
    if (isDemoEmail && password == 'password123') {
      await Future.delayed(const Duration(milliseconds: 800));
      final demoUser = User(
        id: 'demo_${role.name}_001',
        email: email,
        phone: '+254712345678',
        name: 'Demo ${role.name.substring(0, 1).toUpperCase()}${role.name.substring(1)}',
        role: role,
        status: UserStatus.approved,
        createdAt: DateTime.now(),
      );
      state = AuthAuthenticated(demoUser);
      return;
    }

    try {
      final request = LoginRequest(
        email: email,
        password: password,
        role: role,
      );
      final user = await _authRepository.login(request);
      state = AuthAuthenticated(user);
    } catch (e) {
      state = AuthError(e.toString());
    }
  }

  Future<void> register(RegisterRequest request) async {
    state = const AuthLoading();
    try {
      final user = await _authRepository.register(request);
      state = AuthAuthenticated(user);
    } catch (e) {
      state = AuthError(e.toString());
    }
  }

  Future<void> logout() async {
    state = const AuthLoading();
    try {
      await _authRepository.logout();
      state = const AuthUnauthenticated();
    } catch (e) {
      state = AuthError(e.toString());
    }
  }

  void clearError() {
    if (state is AuthError) {
      state = const AuthUnauthenticated();
    }
  }

  // For demo/testing without backend
  Future<void> loginDemo(UserRole role) async {
    state = const AuthLoading();
    await Future.delayed(const Duration(milliseconds: 500));
    
    final demoUser = User(
      id: 'demo_${role.name}_001',
      email: 'demo@oros.co.ke',
      phone: '+254712345678',
      name: 'Demo ${role.name.substring(0, 1).toUpperCase()}${role.name.substring(1)}',
      role: role,
      status: UserStatus.approved,
      createdAt: DateTime.now(),
    );
    
    state = AuthAuthenticated(demoUser);
  }
}

// Auth Provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authRepository = ref.read(authRepositoryProvider);
  return AuthNotifier(authRepository);
});

// Convenience providers
final currentUserProvider = Provider<User?>((ref) {
  final authState = ref.watch(authProvider);
  if (authState is AuthAuthenticated) {
    return authState.user;
  }
  return null;
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  final authState = ref.watch(authProvider);
  return authState is AuthAuthenticated;
});

