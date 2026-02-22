class ApiEndpoints {
  ApiEndpoints._();

  // Base URL - Replace with actual API URL
  static const String baseUrl = 'https://api.oros.co.ke/v1';

  // Auth Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';

  // User Endpoints
  static const String users = '/users';
  static const String currentUser = '/users/me';
  static const String updateProfile = '/users/me';
  static const String uploadDocument = '/users/documents';

  // Customer Endpoints
  static const String customers = '/customers';

  // Rider Endpoints
  static const String riders = '/riders';
  static const String riderLocation = '/riders/location';
  static const String riderAvailability = '/riders/availability';
  static const String riderEarnings = '/riders/earnings';

  // Provider Endpoints
  static const String providers = '/providers';
  static const String providerAvailability = '/providers/availability';

  // Order Endpoints
  static const String orders = '/orders';
  static const String orderStatus = '/orders/status';
  static const String assignRider = '/orders/assign-rider';
  static const String assignProvider = '/orders/assign-provider';

  // Claim Endpoints
  static const String claims = '/claims';

  // AI/Chat Endpoints
  static const String openRouterBaseUrl = 'https://openrouter.ai/api/v1';
  static const String chatCompletions = '/chat/completions';

  // Maps
  static const String googleMapsBaseUrl = 'https://maps.googleapis.com/maps/api';
  static const String directions = '/directions/json';
  static const String geocode = '/geocode/json';
}

