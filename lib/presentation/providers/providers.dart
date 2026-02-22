import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local/local_storage.dart';
import '../../data/datasources/remote/api_client.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/order_repository.dart';
import '../../services/location_service.dart';

// Global LocalStorage instance that gets initialized in main.dart
LocalStorage? _localStorageInstance;

void setLocalStorageInstance(LocalStorage instance) {
  _localStorageInstance = instance;
}

// Local Storage Provider
final localStorageProvider = Provider<LocalStorage>((ref) {
  return _localStorageInstance ?? LocalStorage();
});

// API Client Provider
final apiClientProvider = Provider<ApiClient>((ref) {
  final localStorage = ref.read(localStorageProvider);
  return ApiClient(localStorage);
});

// Repository Providers
final authRepositoryProvider = Provider<IAuthRepository>((ref) {
  final apiClient = ref.read(apiClientProvider);
  final localStorage = ref.read(localStorageProvider);
  return AuthRepository(apiClient, localStorage);
});

final orderRepositoryProvider = Provider<IOrderRepository>((ref) {
  final apiClient = ref.read(apiClientProvider);
  return OrderRepository(apiClient);
});

// Service Providers
final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService();
});
