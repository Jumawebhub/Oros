import '../datasources/local/local_storage.dart';
import '../datasources/remote/api_client.dart';
import '../models/user_model.dart';
import '../models/auth_request.dart';
import '../../core/constants/api_endpoints.dart';

abstract class IAuthRepository {
  Future<User> login(LoginRequest request);
  Future<User> register(RegisterRequest request);
  Future<void> logout();
  Future<User?> getCurrentUser();
  bool isLoggedIn();
}

class AuthRepository implements IAuthRepository {
  final ApiClient _apiClient;
  final LocalStorage _localStorage;

  AuthRepository(this._apiClient, this._localStorage);

  @override
  Future<User> login(LoginRequest request) async {
    final response = await _apiClient.post(
      ApiEndpoints.login,
      data: request.toJson(),
    );

    final authResponse = AuthResponse.fromJson(
      response.data as Map<String, dynamic>,
    );

    // Save tokens and user
    await _localStorage.saveToken(authResponse.accessToken);
    await _localStorage.saveRefreshToken(authResponse.refreshToken);
    await _localStorage.saveUser(authResponse.user);

    return authResponse.user;
  }

  @override
  Future<User> register(RegisterRequest request) async {
    final response = await _apiClient.post(
      ApiEndpoints.register,
      data: request.toJson(),
    );

    final authResponse = AuthResponse.fromJson(
      response.data as Map<String, dynamic>,
    );

    // Save tokens and user
    await _localStorage.saveToken(authResponse.accessToken);
    await _localStorage.saveRefreshToken(authResponse.refreshToken);
    await _localStorage.saveUser(authResponse.user);

    return authResponse.user;
  }

  @override
  Future<void> logout() async {
    try {
      await _apiClient.post(ApiEndpoints.logout);
    } catch (_) {
      // Ignore errors on logout
    } finally {
      await _localStorage.clearAuth();
    }
  }

  @override
  Future<User?> getCurrentUser() async {
    // First check local storage
    final cachedUser = _localStorage.getUser();
    if (cachedUser != null) {
      return cachedUser;
    }

    // If not in cache, fetch from server
    final token = _localStorage.getToken();
    if (token == null) return null;

    try {
      final response = await _apiClient.get(ApiEndpoints.currentUser);
      final user = User.fromJson(response.data as Map<String, dynamic>);
      await _localStorage.saveUser(user);
      return user;
    } catch (_) {
      return null;
    }
  }

  @override
  bool isLoggedIn() {
    return _localStorage.getToken() != null;
  }
}

