# Oros (CleanKenya) - Laundry Service Platform

## Complete Technical Documentation - Flutter/Android Version

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Technology Stack](#2-technology-stack)
3. [Project Structure](#3-project-structure)
4. [Architecture](#4-architecture)
5. [Data Models](#5-data-models)
6. [Authentication System](#6-authentication-system)
7. [User Roles & Dashboards](#7-user-roles--dashboards)
8. [Core Widgets & Screens](#8-core-widgets--screens)
9. [Services](#9-services)
10. [Navigation & Routing](#10-navigation--routing)
11. [State Management](#11-state-management)
12. [UI Components](#12-ui-components)
13. [Maps Integration](#13-maps-integration)
14. [Business Logic](#14-business-logic)
15. [Development Setup](#15-development-setup)
16. [API Integration Points](#16-api-integration-points)
17. [Future Enhancements](#17-future-enhancements)

---

## 1. Project Overview

**Oros** (also known as CleanKenya) is a professional laundry service platform designed for the Kenyan market. It connects customers with laundry service providers through a network of riders who handle pickup and delivery logistics.

### Key Value Propositions

- **Convenience**: Free pickup and delivery service
- **Standardized Pricing**: Transparent, uniform pricing across Kenya
- **Real-time Tracking**: Track orders throughout the entire process
- **Multi-stakeholder Platform**: Serves customers, providers, riders, and administrators
- **AI-Powered Features**: Chat moderation and intelligent rider matching

### Target Market

- **Primary**: Urban Kenya (Nairobi and surrounding areas)
- **Currency**: Kenya Shillings (KES)
- **Language**: English

---

## 2. Technology Stack

### Core Framework
| Technology | Version | Purpose |
|------------|---------|---------|
| Flutter | 3.x | Cross-platform UI framework |
| Dart | 3.x | Programming language |
| Android SDK | 33+ | Android platform tools |

### State Management
| Technology | Purpose |
|------------|---------|
| Riverpod | Reactive state management |
| Flutter Bloc (alt) | Business logic component pattern |
| Hive / SharedPreferences | Local data persistence |

### UI & Styling
| Technology | Purpose |
|------------|---------|
| Material Design 3 | Google's design system |
| Flutter Widgets | Native UI components |
| Google Fonts | Typography |
| Flutter SVG | SVG rendering |
| Cached Network Image | Image caching |

### Navigation & Routing
| Technology | Purpose |
|------------|---------|
| GoRouter | Declarative routing |
| Auto Route (alt) | Code generation routing |

### Maps & Location
| Technology | Purpose |
|------------|---------|
| Google Maps Flutter | Interactive maps |
| Geolocator | GPS location services |
| Flutter Polyline Points | Route visualization |

### Networking & API
| Technology | Purpose |
|------------|---------|
| Dio | HTTP client with interceptors |
| Retrofit | Type-safe API client |
| json_serializable | JSON serialization |

### AI Integration
| Technology | Purpose |
|------------|---------|
| OpenRouter API | AI chat, moderation, rider matching |
| HTTP Package | API communication |

### Firebase Services (Optional)
| Technology | Purpose |
|------------|---------|
| Firebase Auth | Authentication |
| Cloud Firestore | Real-time database |
| Firebase Storage | File uploads |
| Firebase Messaging | Push notifications |

### Development Tools
| Tool | Purpose |
|------|---------|
| Flutter DevTools | Debugging & performance |
| flutter_lints | Code analysis |
| build_runner | Code generation |
| flutter_test | Unit & widget testing |

---

## 3. Project Structure

```
oros_laundry_app/
├── android/                      # Android native code
│   ├── app/
│   │   ├── src/main/
│   │   │   ├── AndroidManifest.xml
│   │   │   └── kotlin/
│   │   └── build.gradle
│   └── build.gradle
├── ios/                          # iOS native code (for future)
├── lib/                          # Main Dart source code
│   ├── core/                     # Core utilities & constants
│   │   ├── constants/
│   │   │   ├── app_colors.dart
│   │   │   ├── app_strings.dart
│   │   │   └── api_endpoints.dart
│   │   ├── theme/
│   │   │   ├── app_theme.dart
│   │   │   └── text_styles.dart
│   │   ├── utils/
│   │   │   ├── validators.dart
│   │   │   └── helpers.dart
│   │   └── errors/
│   │       └── exceptions.dart
│   ├── data/                     # Data layer
│   │   ├── models/               # Data models
│   │   │   ├── user_model.dart
│   │   │   ├── order_model.dart
│   │   │   ├── claim_model.dart
│   │   │   └── rider_model.dart
│   │   ├── repositories/         # Repository implementations
│   │   │   ├── auth_repository.dart
│   │   │   ├── order_repository.dart
│   │   │   └── user_repository.dart
│   │   └── datasources/          # API & local data sources
│   │       ├── remote/
│   │       │   ├── api_client.dart
│   │       │   └── auth_api.dart
│   │       └── local/
│   │           └── local_storage.dart
│   ├── domain/                   # Business logic layer
│   │   ├── entities/             # Domain entities
│   │   │   ├── user.dart
│   │   │   ├── order.dart
│   │   │   └── claim.dart
│   │   ├── repositories/         # Repository interfaces
│   │   │   ├── i_auth_repository.dart
│   │   │   └── i_order_repository.dart
│   │   └── usecases/             # Use cases
│   │       ├── auth/
│   │       │   ├── login_usecase.dart
│   │       │   └── register_usecase.dart
│   │       └── order/
│   │           ├── create_order_usecase.dart
│   │           └── get_orders_usecase.dart
│   ├── presentation/             # UI layer
│   │   ├── providers/            # Riverpod providers
│   │   │   ├── auth_provider.dart
│   │   │   ├── order_provider.dart
│   │   │   └── theme_provider.dart
│   │   ├── screens/              # Screen widgets
│   │   │   ├── auth/
│   │   │   │   ├── login_screen.dart
│   │   │   │   └── register_screen.dart
│   │   │   ├── customer/
│   │   │   │   ├── customer_dashboard.dart
│   │   │   │   ├── order_tracking_screen.dart
│   │   │   │   └── profile_screen.dart
│   │   │   ├── provider/
│   │   │   │   ├── provider_dashboard.dart
│   │   │   │   └── order_management_screen.dart
│   │   │   ├── rider/
│   │   │   │   ├── rider_dashboard.dart
│   │   │   │   └── task_screen.dart
│   │   │   ├── admin/
│   │   │   │   ├── admin_dashboard.dart
│   │   │   │   └── user_management_screen.dart
│   │   │   └── splash_screen.dart
│   │   ├── widgets/              # Reusable widgets
│   │   │   ├── common/
│   │   │   │   ├── custom_button.dart
│   │   │   │   ├── custom_text_field.dart
│   │   │   │   ├── loading_indicator.dart
│   │   │   │   └── error_widget.dart
│   │   │   ├── cards/
│   │   │   │   ├── order_card.dart
│   │   │   │   ├── service_card.dart
│   │   │   │   └── stats_card.dart
│   │   │   ├── dialogs/
│   │   │   │   ├── order_dialog.dart
│   │   │   │   └── confirmation_dialog.dart
│   │   │   └── maps/
│   │   │       ├── delivery_map.dart
│   │   │       └── navigation_map.dart
│   │   └── router/               # App routing
│   │       └── app_router.dart
│   ├── services/                 # External services
│   │   ├── ai_service.dart
│   │   ├── location_service.dart
│   │   └── notification_service.dart
│   └── main.dart                 # App entry point
├── test/                         # Test files
│   ├── unit/
│   ├── widget/
│   └── integration/
├── assets/                       # Static assets
│   ├── images/
│   ├── icons/
│   └── fonts/
├── pubspec.yaml                  # Dependencies
├── analysis_options.yaml         # Lint rules
└── README.md
```

---

## 4. Architecture

### Clean Architecture Pattern

The Flutter app follows **Clean Architecture** with three main layers:

```
┌─────────────────────────────────────────────────────────────────┐
│                    PRESENTATION LAYER (UI)                      │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │                      SCREENS                              │  │
│  │  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐    │  │
│  │  │ Customer │ │ Provider │ │  Rider   │ │  Admin   │    │  │
│  │  │Dashboard │ │Dashboard │ │Dashboard │ │Dashboard │    │  │
│  │  └──────────┘ └──────────┘ └──────────┘ └──────────┘    │  │
│  ├──────────────────────────────────────────────────────────┤  │
│  │                      WIDGETS                              │  │
│  │  ┌─────────┐ ┌─────────┐ ┌─────────┐ ┌─────────┐        │  │
│  │  │ Cards   │ │ Dialogs │ │  Maps   │ │ Common  │        │  │
│  │  └─────────┘ └─────────┘ └─────────┘ └─────────┘        │  │
│  ├──────────────────────────────────────────────────────────┤  │
│  │              STATE MANAGEMENT (Riverpod)                  │  │
│  │  ┌────────────┐ ┌────────────┐ ┌────────────┐            │  │
│  │  │AuthProvider│ │OrderProvider│ │ThemeProvider│           │  │
│  │  └────────────┘ └────────────┘ └────────────┘            │  │
│  └──────────────────────────────────────────────────────────┘  │
├─────────────────────────────────────────────────────────────────┤
│                      DOMAIN LAYER                               │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │
│  │   Entities   │  │  Use Cases   │  │ Repositories │          │
│  │  (User,Order)│  │(Login,Create)│  │ (Interfaces) │          │
│  └──────────────┘  └──────────────┘  └──────────────┘          │
├─────────────────────────────────────────────────────────────────┤
│                       DATA LAYER                                │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │
│  │    Models    │  │ Repositories │  │ Data Sources │          │
│  │ (JSON/Dart)  │  │   (Impl)     │  │ (API/Local)  │          │
│  └──────────────┘  └──────────────┘  └──────────────┘          │
├─────────────────────────────────────────────────────────────────┤
│                    EXTERNAL SERVICES                            │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐          │
│  │  OpenRouter  │  │ Google Maps  │  │    Hive/     │          │
│  │   (AI API)   │  │   (Maps)     │  │SharedPrefs   │          │
│  └──────────────┘  └──────────────┘  └──────────────┘          │
└─────────────────────────────────────────────────────────────────┘
```

### Application Flow

```
App Launch → Splash Screen → Auth Check → Role Detection → Dashboard
      │            │              │              │
      │            │              │              ├── Customer → CustomerDashboard
      │            │              │              ├── Provider → ProviderDashboard
      │            │              │              ├── Rider → RiderDashboard
      │            │              │              └── Admin → AdminDashboard
      │            │              │
      │            │              └── Not Authenticated → LoginScreen
      │            │
      │            └── Initialize Services (Location, Notifications)
      │
      └── Load Theme & Localization
```

### Dependency Injection

Using **Riverpod** for dependency injection:

```dart
// Provider definitions
final authRepositoryProvider = Provider<IAuthRepository>((ref) {
  return AuthRepository(ref.read(apiClientProvider));
});

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.read(authRepositoryProvider));
});
```

---

## 5. Data Models

All Dart models are defined in `lib/data/models/` with JSON serialization support.

### User Model

```dart
// lib/data/models/user_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

enum UserRole { customer, rider, provider, admin }
enum UserStatus { pending, approved, rejected }

@freezed
class User with _$User {
  const factory User({
    required String id,
    required String email,
    required String phone,
    required String name,
    required UserRole role,
    required UserStatus status,
    required DateTime createdAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
```

### Customer Model

```dart
// lib/data/models/customer_model.dart
@freezed
class Customer with _$Customer {
  const factory Customer({
    required String id,
    required String email,
    required String phone,
    required String name,
    required String address,
    required UserStatus status,
    required DateTime createdAt,
  }) = _Customer;

  factory Customer.fromJson(Map<String, dynamic> json) => _$CustomerFromJson(json);
}
```

### Rider Model

```dart
// lib/data/models/rider_model.dart
@freezed
class MotorbikeDetails with _$MotorbikeDetails {
  const factory MotorbikeDetails({
    required String plateNumber,
    required String model,
    required String year,
  }) = _MotorbikeDetails;

  factory MotorbikeDetails.fromJson(Map<String, dynamic> json) =>
      _$MotorbikeDetailsFromJson(json);
}

@freezed
class LatLng with _$LatLng {
  const factory LatLng({
    required double lat,
    required double lng,
  }) = _LatLng;

  factory LatLng.fromJson(Map<String, dynamic> json) => _$LatLngFromJson(json);
}

@freezed
class Rider with _$Rider {
  const factory Rider({
    required String id,
    required String email,
    required String phone,
    required String name,
    required MotorbikeDetails motorbikeDetails,
    required String licenseNumber,
    required String idNumber,
    required LatLng location,
    required bool isAvailable,
    required double earnings,
    required UserStatus status,
    required DateTime createdAt,
  }) = _Rider;

  factory Rider.fromJson(Map<String, dynamic> json) => _$RiderFromJson(json);
}
```

### Provider Model

```dart
// lib/data/models/provider_model.dart
@freezed
class ServiceProvider with _$ServiceProvider {
  const factory ServiceProvider({
    required String id,
    required String email,
    required String phone,
    required String name,
    required String businessName,
    required int capacity,
    required List<String> services,
    required LatLng location,
    required bool isAvailable,
    required double earnings,
    required UserStatus status,
    required DateTime createdAt,
  }) = _ServiceProvider;

  factory ServiceProvider.fromJson(Map<String, dynamic> json) =>
      _$ServiceProviderFromJson(json);
}
```

### Order Model

```dart
// lib/data/models/order_model.dart
enum ServiceType {
  carpetCleaning,
  duvetCleaning,
  dryCleaning,
  wetWash,
  ironingOnly,
  whitening
}

enum OrderStatus {
  pending,
  assigned,
  pickedUp,
  inProgress,
  ready,
  delivered,
  completed
}

enum PaymentStatus { pending, paid, failed }

@freezed
class Pricing with _$Pricing {
  const factory Pricing({
    required double serviceAmount,
    required double transactionFee,
    required double total,
  }) = _Pricing;

  factory Pricing.fromJson(Map<String, dynamic> json) => _$PricingFromJson(json);
}

@freezed
class OrderItem with _$OrderItem {
  const factory OrderItem({
    required String id,
    required String type,
    required int quantity,
    required String description,
    String? specialInstructions,
  }) = _OrderItem;

  factory OrderItem.fromJson(Map<String, dynamic> json) => _$OrderItemFromJson(json);
}

@freezed
class Order with _$Order {
  const factory Order({
    required String id,
    required String customerId,
    String? providerId,
    String? riderId,
    required ServiceType service,
    required OrderStatus status,
    required List<OrderItem> items,
    required String pickupAddress,
    required String deliveryAddress,
    required DateTime scheduledPickup,
    required DateTime estimatedDelivery,
    required Pricing pricing,
    required PaymentStatus paymentStatus,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}
```

### Claim Model

```dart
// lib/data/models/claim_model.dart
enum ClaimType { lost, damaged }
enum ClaimStatus { pending, approved, rejected, compensated }

@freezed
class Claim with _$Claim {
  const factory Claim({
    required String id,
    required String orderId,
    required String customerId,
    required ClaimType type,
    required String description,
    required List<String> evidence,  // List of image URLs
    required ClaimStatus status,
    double? compensationAmount,
    required DateTime createdAt,
  }) = _Claim;

  factory Claim.fromJson(Map<String, dynamic> json) => _$ClaimFromJson(json);
}
```

---

## 6. Authentication System

### Location
`lib/presentation/providers/auth_provider.dart`

### Overview
The authentication system uses **Riverpod** for state management with a clean separation between UI and business logic. Supports Firebase Auth or custom backend authentication.

### Auth State

```dart
// lib/presentation/providers/auth_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.authenticated(User user) = _Authenticated;
  const factory AuthState.unauthenticated() = _Unauthenticated;
  const factory AuthState.error(String message) = _Error;
}
```

### Auth Notifier

```dart
class AuthNotifier extends StateNotifier<AuthState> {
  final IAuthRepository _authRepository;

  AuthNotifier(this._authRepository) : super(const AuthState.initial());

  Future<void> login(String email, String password, UserRole role) async {
    state = const AuthState.loading();
    try {
      final user = await _authRepository.login(email, password, role);
      state = AuthState.authenticated(user);
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  Future<void> register(RegisterRequest request) async {
    state = const AuthState.loading();
    try {
      final user = await _authRepository.register(request);
      state = AuthState.authenticated(user);
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  Future<void> logout() async {
    await _authRepository.logout();
    state = const AuthState.unauthenticated();
  }

  Future<void> checkAuthStatus() async {
    state = const AuthState.loading();
    try {
      final user = await _authRepository.getCurrentUser();
      if (user != null) {
        state = AuthState.authenticated(user);
      } else {
        state = const AuthState.unauthenticated();
      }
    } catch (e) {
      state = const AuthState.unauthenticated();
    }
  }
}
```

### Provider Definition

```dart
// Providers
final authRepositoryProvider = Provider<IAuthRepository>((ref) {
  return AuthRepository(
    ref.read(apiClientProvider),
    ref.read(localStorageProvider),
  );
});

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.read(authRepositoryProvider));
});
```

### Features

1. **Login**: Authenticates user with email, password, and role selection
2. **Register**: Creates new user account with role-specific data
3. **Logout**: Clears user session and tokens
4. **Persistence**: Stores tokens in secure storage (flutter_secure_storage)
5. **Auto-login**: Checks for existing session on app launch

### Usage in Widgets

```dart
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return authState.when(
      initial: () => const SplashScreen(),
      loading: () => const LoadingIndicator(),
      authenticated: (user) => DashboardScreen(user: user),
      unauthenticated: () => const LoginScreen(),
      error: (message) => ErrorScreen(message: message),
    );
  }
}
```

### Protected Routes with GoRouter

```dart
// lib/presentation/router/app_router.dart
final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isAuthenticated = authState is _Authenticated;
      final isAuthRoute = state.matchedLocation == '/login' ||
                          state.matchedLocation == '/register';

      if (!isAuthenticated && !isAuthRoute) {
        return '/login';
      }
      if (isAuthenticated && isAuthRoute) {
        return '/';
      }
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
      GoRoute(path: '/register', builder: (_, __) => const RegisterScreen()),
      GoRoute(path: '/', builder: (_, __) => const RoleBasedDashboard()),
    ],
  );
});
```


---

## 7. User Roles & Dashboards

The platform supports four distinct user roles, each with their own dashboard and capabilities.

### 7.1 Customer Role

**Dashboard Location**: `lib/presentation/screens/customer/customer_dashboard.dart`

**Features**:
- View welcome message and promotions
- Create new laundry orders
- Track order status in real-time
- View order history
- Submit complaints and ratings
- Manage user profile
- Access loyalty program rewards

**Components Used**:
- `OrderDialog` - Create new orders
- `OrderTracking` - Track active orders
- `ComplaintsRatings` - Submit feedback
- `UserProfile` - Manage account settings
- `LoyaltyProgram` - View rewards and points

**Tabs**:
| Tab | Description |
|-----|-------------|
| Home | Overview, promotions, quick actions |
| Track Order | Real-time order tracking |
| History | Past orders |
| Complaints | Submit issues, rate services |
| Profile | Account management |
| Loyalty | Rewards program |

### 7.2 Provider Role

**Dashboard Location**: `lib/presentation/screens/provider/provider_dashboard.dart`

**Features**:
- Manage incoming orders
- Update order status
- Upload verification documents
- View earnings and statistics
- Communicate with customers (AI-moderated)
- Toggle availability status

**Components Used**:
- `OrderManagement` - Handle orders
- `DocumentUpload` - Upload business documents
- `MonitoredChat` - Customer communication

**Business Document Requirements**:
- Business registration certificate
- Tax compliance certificate
- Service quality certifications

### 7.3 Rider Role

**Dashboard Location**: `lib/presentation/screens/rider/rider_dashboard.dart`

**Features**:
- View assigned pickup/delivery tasks
- Toggle online/offline status
- Track daily earnings
- View performance statistics
- Upload required documents
- In-app navigation to locations

**Components Used**:
- `TaskManagement` - View and manage tasks
- `DocumentUpload` - Upload rider documents
- `InAppNavigation` - Map navigation

**Statistics Tracked**:
- Daily earnings (KES)
- Completed tasks count
- Total distance traveled (km)
- Customer rating

**Required Documents**:
- Valid driving license
- National ID
- Vehicle registration (motorbike)

### 7.4 Admin Role

**Dashboard Location**: `lib/presentation/screens/admin/admin_dashboard.dart`

**Features**:
- User management (approve/reject accounts)
- View platform statistics
- Monitor all orders
- Handle escalated complaints
- Manage service providers
- View rider performance

**Components Used**:
- `UserManagement` - Manage all users

---

## 8. Core Widgets & Screens

### 8.1 Authentication Screens

**Location**: `lib/presentation/screens/auth/`

| Widget | File | Purpose |
|--------|------|---------|
| LoginScreen | `login_screen.dart` | User login with role selection |
| RegisterScreen | `register_screen.dart` | User registration form |
| RoleSelectionWidget | `widgets/role_selector.dart` | Role selection chips |

**Role Selection Icons** (Material Icons):
- Customer: `Icons.person`
- Rider: `Icons.delivery_dining`
- Provider: `Icons.store`
- Admin: `Icons.admin_panel_settings`

### 8.2 Customer Screens

**Location**: `lib/presentation/screens/customer/`

| Widget | File | Purpose |
|--------|------|---------|
| CustomerDashboard | `customer_dashboard.dart` | Main customer home |
| OrderTrackingScreen | `order_tracking_screen.dart` | Real-time order tracking |
| OrderHistoryScreen | `order_history_screen.dart` | Past orders list |
| ProfileScreen | `profile_screen.dart` | Profile management |
| ComplaintsScreen | `complaints_screen.dart` | Submit complaints & ratings |
| LoyaltyScreen | `loyalty_screen.dart` | Rewards program |

### 8.3 Provider Screens

**Location**: `lib/presentation/screens/provider/`

| Widget | File | Purpose |
|--------|------|---------|
| ProviderDashboard | `provider_dashboard.dart` | Provider home screen |
| OrderManagementScreen | `order_management_screen.dart` | Manage incoming orders |
| DocumentsScreen | `documents_screen.dart` | Upload verification docs |
| EarningsScreen | `earnings_screen.dart` | View earnings & stats |

### 8.4 Rider Screens

**Location**: `lib/presentation/screens/rider/`

| Widget | File | Purpose |
|--------|------|---------|
| RiderDashboard | `rider_dashboard.dart` | Rider home screen |
| TaskScreen | `task_screen.dart` | View assigned tasks |
| NavigationScreen | `navigation_screen.dart` | In-app map navigation |
| DocumentsScreen | `documents_screen.dart` | Upload rider documents |

### 8.5 Admin Screens

**Location**: `lib/presentation/screens/admin/`

| Widget | File | Purpose |
|--------|------|---------|
| AdminDashboard | `admin_dashboard.dart` | Admin home screen |
| UserManagementScreen | `user_management_screen.dart` | Manage all users |
| OrdersOverviewScreen | `orders_overview_screen.dart` | Monitor all orders |
| ClaimsScreen | `claims_screen.dart` | Handle escalated claims |

### 8.6 Reusable Widgets

**Location**: `lib/presentation/widgets/`

#### Common Widgets (`widgets/common/`)

| Widget | File | Purpose |
|--------|------|---------|
| CustomButton | `custom_button.dart` | Styled buttons |
| CustomTextField | `custom_text_field.dart` | Form text inputs |
| LoadingIndicator | `loading_indicator.dart` | Loading spinners |
| ErrorWidget | `error_widget.dart` | Error display |
| EmptyStateWidget | `empty_state_widget.dart` | Empty list states |

#### Card Widgets (`widgets/cards/`)

| Widget | File | Purpose |
|--------|------|---------|
| OrderCard | `order_card.dart` | Order summary card |
| ServiceCard | `service_card.dart` | Service selection card |
| StatsCard | `stats_card.dart` | Statistics display |
| PromotionCard | `promotion_card.dart` | Promotional banners |

#### Dialog Widgets (`widgets/dialogs/`)

| Widget | File | Purpose |
|--------|------|---------|
| OrderDialog | `order_dialog.dart` | Create new order |
| ConfirmationDialog | `confirmation_dialog.dart` | Action confirmations |
| ImagePickerDialog | `image_picker_dialog.dart` | Select/capture images |

#### Map Widgets (`widgets/maps/`)

| Widget | File | Purpose |
|--------|------|---------|
| DeliveryMap | `delivery_map.dart` | Customer delivery tracking |
| NavigationMap | `navigation_map.dart` | Rider turn-by-turn nav |
| LocationPicker | `location_picker.dart` | Address selection map |



---

## 9. Services

### 9.1 AI Service

**Location**: `lib/services/ai_service.dart`

The AI service integrates with OpenRouter API to provide intelligent features.

```dart
// lib/services/ai_service.dart
import 'package:dio/dio.dart';

class AIService {
  final Dio _dio;
  static const String _baseUrl = 'https://openrouter.ai/api/v1';
  static const String _model = 'gpt-4.1-2025-04-14';

  AIService(this._dio);

  Future<String> sendMessage(List<ChatMessage> messages, {String? context}) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/chat/completions',
        options: Options(headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
        }),
        data: {
          'model': _model,
          'messages': [
            {
              'role': 'system',
              'content': context ?? 'You are an AI assistant for Oros laundry platform.',
            },
            ...messages.map((m) => m.toJson()),
          ],
          'temperature': 0.7,
          'max_tokens': 1000,
        },
      );
      return response.data['choices'][0]['message']['content'];
    } catch (e) {
      return 'Sorry, I could not process your request.';
    }
  }

  Future<String> findNearestRiders(LatLng providerLocation, Map<String, dynamic> orderDetails) async {
    final context = '''
      You are helping to find the nearest available riders for a laundry pickup.
      Provider location: ${providerLocation.lat}, ${providerLocation.lng}
      Order details: $orderDetails
    ''';

    return sendMessage([
      ChatMessage(
        role: 'user',
        content: 'New laundry pickup available: ${orderDetails['service']}',
      ),
    ], context: context);
  }

  Future<ModerationResult> moderateChat(String message, List<String> participants) async {
    final context = 'You are a chat moderator for Oros laundry platform.';

    final response = await sendMessage([
      ChatMessage(
        role: 'user',
        content: 'Moderate: "$message" - Participants: ${participants.join(', ')}',
      ),
    ], context: context);

    final approved = response.toLowerCase().contains('approved');
    final reason = response.contains('REJECTED:')
        ? response.split('REJECTED:')[1].trim()
        : null;

    return ModerationResult(approved: approved, reason: reason);
  }
}

class ChatMessage {
  final String role;
  final String content;

  ChatMessage({required this.role, required this.content});

  Map<String, dynamic> toJson() => {'role': role, 'content': content};
}

class ModerationResult {
  final bool approved;
  final String? reason;

  ModerationResult({required this.approved, this.reason});
}
```

### 9.2 Location Service

**Location**: `lib/services/location_service.dart`

```dart
import 'package:geolocator/geolocator.dart';

class LocationService {
  Future<Position> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied.');
      }
    }

    return await Geolocator.getCurrentPosition();
  }

  Stream<Position> getLocationStream() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    );
  }

  double calculateDistance(LatLng from, LatLng to) {
    return Geolocator.distanceBetween(
      from.lat, from.lng, to.lat, to.lng,
    );
  }
}
```

### 9.3 Notification Service

**Location**: `lib/services/notification_service.dart`

```dart
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    // Request permission
    await _fcm.requestPermission();

    // Initialize local notifications
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _localNotifications.initialize(settings);

    // Listen to foreground messages
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
  }

  Future<String?> getToken() async {
    return await _fcm.getToken();
  }

  void _handleForegroundMessage(RemoteMessage message) {
    _localNotifications.show(
      message.hashCode,
      message.notification?.title,
      message.notification?.body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'oros_channel',
          'Oros Notifications',
          importance: Importance.high,
        ),
      ),
    );
  }
}
```

---

## 10. Navigation & Routing

**Location**: `lib/presentation/router/app_router.dart`

### GoRouter Configuration

```dart
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: authState,
    redirect: (context, state) {
      final isAuthenticated = authState.maybeWhen(
        authenticated: (_) => true,
        orElse: () => false,
      );

      final isAuthRoute = state.matchedLocation.startsWith('/auth');
      final isSplash = state.matchedLocation == '/splash';

      if (isSplash) return null;
      if (!isAuthenticated && !isAuthRoute) return '/auth/login';
      if (isAuthenticated && isAuthRoute) return '/';
      return null;
    },
    routes: _routes,
  );
});

final _routes = [
  // Splash
  GoRoute(
    path: '/splash',
    builder: (context, state) => const SplashScreen(),
  ),

  // Auth Routes
  GoRoute(
    path: '/auth',
    redirect: (_, __) => '/auth/login',
    routes: [
      GoRoute(
        path: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
    ],
  ),

  // Main App (Role-based)
  ShellRoute(
    builder: (context, state, child) => MainScaffold(child: child),
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const RoleBasedDashboard(),
      ),

      // Customer Routes
      GoRoute(
        path: '/orders',
        builder: (context, state) => const OrderHistoryScreen(),
      ),
      GoRoute(
        path: '/orders/:id',
        builder: (context, state) => OrderTrackingScreen(
          orderId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),

      // Rider Routes
      GoRoute(
        path: '/tasks',
        builder: (context, state) => const TaskScreen(),
      ),
      GoRoute(
        path: '/navigate/:orderId',
        builder: (context, state) => NavigationScreen(
          orderId: state.pathParameters['orderId']!,
        ),
      ),

      // Provider Routes
      GoRoute(
        path: '/manage-orders',
        builder: (context, state) => const OrderManagementScreen(),
      ),

      // Admin Routes
      GoRoute(
        path: '/users',
        builder: (context, state) => const UserManagementScreen(),
      ),
    ],
  ),
];
```

### Route Details

| Path | Screen | Auth Required | Roles |
|------|--------|---------------|-------|
| `/splash` | SplashScreen | No | All |
| `/auth/login` | LoginScreen | No | All |
| `/auth/register` | RegisterScreen | No | All |
| `/` | RoleBasedDashboard | Yes | All |
| `/orders` | OrderHistoryScreen | Yes | Customer |
| `/orders/:id` | OrderTrackingScreen | Yes | Customer |
| `/profile` | ProfileScreen | Yes | All |
| `/tasks` | TaskScreen | Yes | Rider |
| `/navigate/:orderId` | NavigationScreen | Yes | Rider |
| `/manage-orders` | OrderManagementScreen | Yes | Provider |
| `/users` | UserManagementScreen | Yes | Admin |

### Role-Based Dashboard

```dart
class RoleBasedDashboard extends ConsumerWidget {
  const RoleBasedDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return authState.maybeWhen(
      authenticated: (user) {
        switch (user.role) {
          case UserRole.customer:
            return const CustomerDashboard();
          case UserRole.rider:
            return const RiderDashboard();
          case UserRole.provider:
            return const ProviderDashboard();
          case UserRole.admin:
            return const AdminDashboard();
        }
      },
      orElse: () => const LoginScreen(),
    );
  }
}
```

### Navigation Usage

```dart
// Navigate to a route
context.go('/orders');

// Navigate with parameters
context.go('/orders/123');

// Push a route (keeps back stack)
context.push('/profile');

// Go back
context.pop();
```

---

## 11. State Management

The app uses **Riverpod** for state management, providing a robust, testable, and scalable solution.

### 11.1 Provider Types

| Type | Purpose | Example |
|------|---------|---------|
| `Provider` | Read-only values/services | Repository instances |
| `StateProvider` | Simple mutable state | Theme mode |
| `StateNotifierProvider` | Complex state with logic | Auth state |
| `FutureProvider` | Async data fetching | User profile |
| `StreamProvider` | Real-time data streams | Order updates |

### 11.2 Auth State Provider

```dart
// lib/presentation/providers/auth_provider.dart
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.read(authRepositoryProvider));
});
```

### 11.3 Order Providers

```dart
// lib/presentation/providers/order_provider.dart

// Fetch all orders
final ordersProvider = FutureProvider<List<Order>>((ref) async {
  final repository = ref.read(orderRepositoryProvider);
  return repository.getOrders();
});

// Fetch single order
final orderProvider = FutureProvider.family<Order, String>((ref, orderId) async {
  final repository = ref.read(orderRepositoryProvider);
  return repository.getOrderById(orderId);
});

// Order state notifier for mutations
final orderNotifierProvider = StateNotifierProvider<OrderNotifier, OrderState>((ref) {
  return OrderNotifier(ref.read(orderRepositoryProvider));
});

class OrderNotifier extends StateNotifier<OrderState> {
  final IOrderRepository _repository;

  OrderNotifier(this._repository) : super(const OrderState.initial());

  Future<void> createOrder(CreateOrderRequest request) async {
    state = const OrderState.loading();
    try {
      final order = await _repository.createOrder(request);
      state = OrderState.success(order);
    } catch (e) {
      state = OrderState.error(e.toString());
    }
  }

  Future<void> updateStatus(String orderId, OrderStatus status) async {
    state = const OrderState.loading();
    try {
      await _repository.updateOrderStatus(orderId, status);
      state = const OrderState.updated();
    } catch (e) {
      state = OrderState.error(e.toString());
    }
  }
}
```

### 11.4 Theme Provider

```dart
// lib/presentation/providers/theme_provider.dart
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  return ThemeNotifier();
});

class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier() : super(ThemeMode.system);

  void setTheme(ThemeMode mode) {
    state = mode;
  }

  void toggleTheme() {
    state = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }
}
```

### 11.5 Local Persistence

```dart
// lib/data/datasources/local/local_storage.dart
import 'package:hive_flutter/hive_flutter.dart';

class LocalStorage {
  late Box<dynamic> _box;

  Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox('oros_storage');
  }

  Future<void> saveUser(User user) async {
    await _box.put('user', user.toJson());
  }

  User? getUser() {
    final json = _box.get('user');
    return json != null ? User.fromJson(json) : null;
  }

  Future<void> saveToken(String token) async {
    await _box.put('auth_token', token);
  }

  String? getToken() {
    return _box.get('auth_token');
  }

  Future<void> clear() async {
    await _box.clear();
  }
}
```

### 11.6 Usage in Widgets

```dart
class OrdersScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(ordersProvider);

    return ordersAsync.when(
      data: (orders) => ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) => OrderCard(order: orders[index]),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => ErrorWidget(message: error.toString()),
    );
  }
}

// Trigger mutations
ref.read(orderNotifierProvider.notifier).createOrder(request);

// Refresh data
ref.refresh(ordersProvider);

// Invalidate and refetch
ref.invalidate(ordersProvider);
```


---

## 12. UI Components (Material Design 3)

The application uses **Material Design 3** (Material You) for a modern, adaptive UI.

### Theme Configuration

```dart
// lib/core/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF10B981), // Emerald
      brightness: Brightness.light,
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
    ),
    cardTheme: CardTheme(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF10B981),
      brightness: Brightness.dark,
    ),
    // ... similar configuration
  );
}
```

### Common Widget Patterns

#### Custom Button

```dart
// lib/presentation/widgets/common/custom_button.dart
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final ButtonStyle? style;

  const CustomButton({
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: style,
      child: isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(text),
    );
  }
}
```

#### Custom TextField

```dart
// lib/presentation/widgets/common/custom_text_field.dart
class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const CustomTextField({
    required this.label,
    this.controller,
    this.validator,
    this.obscureText = false,
    this.keyboardType,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
    );
  }
}
```

### Snackbar/Toast System

```dart
// Show success message
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: const Text('Order placed successfully!'),
    backgroundColor: Colors.green,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    action: SnackBarAction(
      label: 'VIEW',
      textColor: Colors.white,
      onPressed: () => context.go('/orders'),
    ),
  ),
);

// Or use a dedicated toast package
import 'package:fluttertoast/fluttertoast.dart';

Fluttertoast.showToast(
  msg: "Order placed successfully!",
  toastLength: Toast.LENGTH_SHORT,
  gravity: ToastGravity.BOTTOM,
  backgroundColor: Colors.green,
  textColor: Colors.white,
);
```

### Bottom Sheet Dialogs

```dart
showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  ),
  builder: (context) => DraggableScrollableSheet(
    initialChildSize: 0.6,
    minChildSize: 0.3,
    maxChildSize: 0.9,
    expand: false,
    builder: (context, scrollController) => OrderDialog(
      scrollController: scrollController,
    ),
  ),
);
```

---

## 13. Maps Integration

### Google Maps Flutter

**Location**: `lib/presentation/widgets/maps/`

The application uses Google Maps for:
- Real-time rider location tracking
- Turn-by-turn navigation for riders
- Customer delivery tracking
- Address/location picker

### Setup

```yaml
# pubspec.yaml
dependencies:
  google_maps_flutter: ^2.5.0
  geolocator: ^10.1.0
  flutter_polyline_points: ^2.0.0
```

```xml
<!-- android/app/src/main/AndroidManifest.xml -->
<manifest>
  <application>
    <meta-data
      android:name="com.google.android.geo.API_KEY"
      android:value="YOUR_GOOGLE_MAPS_API_KEY"/>
  </application>

  <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
  <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
</manifest>
```

### Delivery Map Widget

```dart
// lib/presentation/widgets/maps/delivery_map.dart
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DeliveryMap extends StatefulWidget {
  final LatLng pickupLocation;
  final LatLng deliveryLocation;
  final LatLng? riderLocation;

  const DeliveryMap({
    required this.pickupLocation,
    required this.deliveryLocation,
    this.riderLocation,
  });

  @override
  State<DeliveryMap> createState() => _DeliveryMapState();
}

class _DeliveryMapState extends State<DeliveryMap> {
  GoogleMapController? _controller;
  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};

  @override
  void initState() {
    super.initState();
    _setupMarkers();
    _getPolyline();
  }

  void _setupMarkers() {
    _markers = {
      Marker(
        markerId: const MarkerId('pickup'),
        position: widget.pickupLocation,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        infoWindow: const InfoWindow(title: 'Pickup Location'),
      ),
      Marker(
        markerId: const MarkerId('delivery'),
        position: widget.deliveryLocation,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        infoWindow: const InfoWindow(title: 'Delivery Location'),
      ),
      if (widget.riderLocation != null)
        Marker(
          markerId: const MarkerId('rider'),
          position: widget.riderLocation!,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
          infoWindow: const InfoWindow(title: 'Rider'),
        ),
    };
  }

  Future<void> _getPolyline() async {
    final polylinePoints = PolylinePoints();
    final result = await polylinePoints.getRouteBetweenCoordinates(
      'YOUR_API_KEY',
      PointLatLng(widget.pickupLocation.latitude, widget.pickupLocation.longitude),
      PointLatLng(widget.deliveryLocation.latitude, widget.deliveryLocation.longitude),
    );

    if (result.points.isNotEmpty) {
      setState(() {
        _polylines.add(Polyline(
          polylineId: const PolylineId('route'),
          points: result.points.map((p) => LatLng(p.latitude, p.longitude)).toList(),
          color: const Color(0xFFEA580C), // Oros orange
          width: 5,
        ));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: widget.pickupLocation,
        zoom: 14,
      ),
      markers: _markers,
      polylines: _polylines,
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
      onMapCreated: (controller) => _controller = controller,
    );
  }
}
```

### Navigation Map for Riders

```dart
// lib/presentation/widgets/maps/navigation_map.dart
class NavigationMap extends ConsumerStatefulWidget {
  final LatLng destination;
  final String destinationName;

  const NavigationMap({
    required this.destination,
    required this.destinationName,
  });

  @override
  ConsumerState<NavigationMap> createState() => _NavigationMapState();
}

class _NavigationMapState extends ConsumerState<NavigationMap> {
  LatLng? _currentPosition;
  StreamSubscription<Position>? _positionStream;

  @override
  void initState() {
    super.initState();
    _startLocationUpdates();
  }

  void _startLocationUpdates() {
    final locationService = ref.read(locationServiceProvider);
    _positionStream = locationService.getLocationStream().listen((position) {
      setState(() {
        _currentPosition = LatLng(position.latitude, position.longitude);
      });
    });
  }

  void _openExternalNavigation() async {
    final url = 'google.navigation:q=${widget.destination.latitude},${widget.destination.longitude}';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: GoogleMap(
            initialCameraPosition: CameraPosition(
              target: widget.destination,
              zoom: 15,
              tilt: 45,
            ),
            markers: {
              Marker(
                markerId: const MarkerId('destination'),
                position: widget.destination,
              ),
              if (_currentPosition != null)
                Marker(
                  markerId: const MarkerId('current'),
                  position: _currentPosition!,
                  icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
                ),
            },
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: _openExternalNavigation,
              icon: const Icon(Icons.navigation),
              label: Text('Navigate to ${widget.destinationName}'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    super.dispose();
  }
}
```

---

## 14. Business Logic

### 14.1 Available Services

| Service | Code | Price (KES) |
|---------|------|-------------|
| Carpet Cleaning | `carpet-cleaning` | 300 |
| Duvet Cleaning | `duvet-cleaning` | 300 |
| Dry Cleaning | `dry-cleaning` | 300 |
| Wet Wash | `wet-wash` | 300 |
| Ironing Only | `ironing-only` | 300 |
| Whitening | `whitening` | 300 |

**Note**: All services have standardized pricing of 300 KES + 15 KES transaction fee = 315 KES total.

### 14.2 Order Lifecycle

```
┌──────────┐
│ PENDING  │ Customer places order
└────┬─────┘
     │
     ▼
┌──────────┐
│ ASSIGNED │ Provider accepts, rider assigned
└────┬─────┘
     │
     ▼
┌───────────┐
│ PICKED-UP │ Rider collects from customer
└────┬──────┘
     │
     ▼
┌─────────────┐
│ IN-PROGRESS │ Provider processing laundry
└────┬────────┘
     │
     ▼
┌───────┐
│ READY │ Laundry complete, awaiting pickup
└───┬───┘
    │
    ▼
┌───────────┐
│ DELIVERED │ Rider delivered to customer
└────┬──────┘
     │
     ▼
┌───────────┐
│ COMPLETED │ Customer confirms receipt
└───────────┘
```

### 14.3 Pricing Structure

```dart
final pricing = Pricing(
  serviceAmount: 300,    // Base service cost
  transactionFee: 15,    // Platform fee (5%)
  total: 315,            // Customer pays
);
```

### 14.4 User Verification Flow

**Providers**:
1. Register with business details
2. Upload verification documents
3. Admin reviews and approves/rejects
4. Status changes: `pending` → `approved` / `rejected`

**Riders**:
1. Register with personal + vehicle details
2. Upload license, ID, vehicle documents
3. Admin verification
4. Status update enables task assignment

### 14.5 Claims Process

```
Customer submits claim (lost/damaged)
        │
        ▼
    ┌────────┐
    │PENDING │ Claim created with evidence
    └───┬────┘
        │ Admin review
        ▼
   ┌─────────────────┐
   │                 │
┌──┴───┐        ┌────┴────┐
│APPROVED│      │REJECTED │
└───┬────┘      └─────────┘
    │
    ▼
┌────────────┐
│COMPENSATED │ Refund processed
└────────────┘
```


---

## 15. Development Setup

### Prerequisites

- Flutter SDK 3.16+ ([Install Flutter](https://docs.flutter.dev/get-started/install))
- Android Studio or VS Code with Flutter extensions
- Android SDK 33+
- JDK 17+

### Installation

```bash
# Clone the repository
git clone <repository-url>
cd oros_laundry_app

# Get Flutter dependencies
flutter pub get

# Generate code (freezed, json_serializable)
flutter pub run build_runner build --delete-conflicting-outputs
```

### Run Development

```bash
# Check connected devices
flutter devices

# Run on connected device/emulator
flutter run

# Run with hot reload enabled (default)
flutter run --debug

# Run on specific device
flutter run -d <device_id>
```

### Build for Production

```bash
# Build APK (Android)
flutter build apk --release

# Build App Bundle (Play Store)
flutter build appbundle --release

# Build with specific flavor
flutter build apk --release --flavor production
```

### Environment Configuration

Create environment files for different configurations:

```dart
// lib/core/config/env_config.dart
abstract class EnvConfig {
  static const String googleMapsApiKey = String.fromEnvironment(
    'GOOGLE_MAPS_API_KEY',
    defaultValue: 'YOUR_DEV_API_KEY',
  );

  static const String openRouterApiKey = String.fromEnvironment(
    'OPENROUTER_API_KEY',
    defaultValue: 'YOUR_DEV_API_KEY',
  );

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:3000/api', // Android emulator localhost
  );
}
```

Run with environment variables:
```bash
flutter run --dart-define=GOOGLE_MAPS_API_KEY=your_key --dart-define=API_BASE_URL=https://api.example.com
```

### Project Commands

| Command | Description |
|---------|-------------|
| `flutter pub get` | Install dependencies |
| `flutter pub run build_runner build` | Generate code |
| `flutter run` | Run debug build |
| `flutter build apk` | Build release APK |
| `flutter build appbundle` | Build Play Store bundle |
| `flutter test` | Run unit tests |
| `flutter test --coverage` | Run tests with coverage |
| `flutter analyze` | Analyze code |
| `flutter clean` | Clean build files |

### Dependencies (pubspec.yaml)

```yaml
name: oros_laundry_app
description: Professional laundry service platform for Kenya
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter

  # State Management
  flutter_riverpod: ^2.4.9
  riverpod_annotation: ^2.3.3

  # Routing
  go_router: ^13.0.0

  # Networking
  dio: ^5.4.0
  retrofit: ^4.0.3

  # Data Classes & Serialization
  freezed_annotation: ^2.4.1
  json_annotation: ^4.8.1

  # Local Storage
  hive_flutter: ^1.1.0
  flutter_secure_storage: ^9.0.0

  # Maps & Location
  google_maps_flutter: ^2.5.0
  geolocator: ^10.1.0
  flutter_polyline_points: ^2.0.0

  # Firebase (Optional)
  firebase_core: ^2.24.2
  firebase_auth: ^4.16.0
  cloud_firestore: ^4.14.0
  firebase_messaging: ^14.7.9

  # UI Components
  flutter_svg: ^2.0.9
  cached_network_image: ^3.3.1
  shimmer: ^3.0.0

  # Utilities
  intl: ^0.18.1
  url_launcher: ^6.2.2
  image_picker: ^1.0.5
  permission_handler: ^11.1.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.1
  build_runner: ^2.4.7
  freezed: ^2.4.6
  json_serializable: ^6.7.1
  retrofit_generator: ^8.0.6
  riverpod_generator: ^2.3.9
  mockito: ^5.4.4

flutter:
  uses-material-design: true
  assets:
    - assets/images/
    - assets/icons/
  fonts:
    - family: Poppins
      fonts:
        - asset: assets/fonts/Poppins-Regular.ttf
        - asset: assets/fonts/Poppins-Bold.ttf
          weight: 700
```

---

## 16. API Integration Points

The application is designed with mock data but structured for easy backend integration.

### Authentication Endpoints (To Implement)

```
POST /api/auth/login
Body: { email, password, role }
Response: { user, token }

POST /api/auth/register
Body: { email, password, name, phone, role, ...roleSpecificFields }
Response: { user, token }

POST /api/auth/logout
Headers: Authorization: Bearer <token>

GET /api/auth/me
Headers: Authorization: Bearer <token>
Response: { user }
```

### Order Endpoints (To Implement)

```
GET    /api/orders              - List orders (filtered by role)
GET    /api/orders/:id          - Get order details
POST   /api/orders              - Create new order
PATCH  /api/orders/:id/status   - Update order status
DELETE /api/orders/:id          - Cancel order
```

### User Endpoints (To Implement)

```
GET    /api/users               - List users (admin)
GET    /api/users/:id           - Get user profile
PATCH  /api/users/:id           - Update user profile
PATCH  /api/users/:id/status    - Approve/reject user (admin)
DELETE /api/users/:id           - Delete user
```

### Document Upload Endpoints (To Implement)

```
POST   /api/documents/upload    - Upload verification document
GET    /api/documents/:userId   - Get user's documents
DELETE /api/documents/:id       - Delete document
```

### Claims Endpoints (To Implement)

```
GET    /api/claims              - List claims
POST   /api/claims              - Submit new claim
PATCH  /api/claims/:id/status   - Update claim status (admin)
```

### Integration Example with Retrofit

```dart
// lib/data/datasources/remote/auth_api.dart
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

part 'auth_api.g.dart';

@RestApi()
abstract class AuthApi {
  factory AuthApi(Dio dio, {String baseUrl}) = _AuthApi;

  @POST('/auth/login')
  Future<LoginResponse> login(@Body() LoginRequest request);

  @POST('/auth/register')
  Future<RegisterResponse> register(@Body() RegisterRequest request);

  @POST('/auth/logout')
  Future<void> logout();

  @GET('/auth/me')
  Future<User> getCurrentUser();
}

// Usage in repository
class AuthRepository implements IAuthRepository {
  final AuthApi _api;
  final LocalStorage _localStorage;

  AuthRepository(this._api, this._localStorage);

  @override
  Future<User> login(String email, String password, UserRole role) async {
    final response = await _api.login(LoginRequest(
      email: email,
      password: password,
      role: role,
    ));
    await _localStorage.saveToken(response.token);
    await _localStorage.saveUser(response.user);
    return response.user;
  }
}
```

---

## 17. Future Enhancements

### High Priority

1. **Backend API Development**
   - RESTful API with Node.js/Express or similar
   - Database integration (PostgreSQL/MongoDB)
   - JWT authentication

2. **Payment Integration**
   - M-Pesa integration (primary for Kenya)
   - Card payments via Stripe/Paystack
   - In-app wallet system

3. **Real-time Features**
   - WebSocket for live order tracking
   - Push notifications
   - Real-time chat

4. **Geolocation Services**
   - Actual GPS tracking for riders
   - Geofencing for service areas
   - Distance-based pricing

### Medium Priority

5. **Enhanced AI Features**
   - Smart order recommendations
   - Predictive delivery times
   - Automated customer support

6. **Analytics Dashboard**
   - Business intelligence for admins
   - Provider performance metrics
   - Customer behavior analysis

7. **Multi-language Support**
   - Swahili translation
   - i18n implementation

8. **iOS Support**
   - Build for iOS using same Flutter codebase
   - Apple Pay integration
   - iOS-specific UI adaptations

### Low Priority

9. **Advanced Features**
   - Subscription plans
   - Bulk order discounts
   - Referral program
   - Integration with other services
   - Offline support with local database sync

10. **Marketing & Growth**
    - Deep linking support
    - Social media sharing
    - In-app referral system
    - App Store optimization

---

## Appendix A: File Reference

### Key Files Quick Reference

| Purpose | File Location |
|---------|---------------|
| App Entry | `lib/main.dart` |
| App Configuration | `lib/app.dart` |
| Theme Configuration | `lib/core/theme/app_theme.dart` |
| Environment Config | `lib/core/config/env_config.dart` |
| Data Models | `lib/data/models/` |
| Repositories | `lib/data/repositories/` |
| API Clients | `lib/data/datasources/remote/` |
| Local Storage | `lib/data/datasources/local/` |
| Riverpod Providers | `lib/presentation/providers/` |
| Router Config | `lib/presentation/router/app_router.dart` |
| Customer Screens | `lib/presentation/screens/customer/` |
| Provider Screens | `lib/presentation/screens/provider/` |
| Rider Screens | `lib/presentation/screens/rider/` |
| Admin Screens | `lib/presentation/screens/admin/` |
| Reusable Widgets | `lib/presentation/widgets/` |
| AI Service | `lib/services/ai_service.dart` |
| Location Service | `lib/services/location_service.dart` |
| Dependencies | `pubspec.yaml` |
| Android Config | `android/app/build.gradle` |
| Android Manifest | `android/app/src/main/AndroidManifest.xml` |

---

## Appendix B: Design System

### Color Palette (Material Design 3)

```dart
// Primary color seed
const Color primarySeed = Color(0xFF10B981); // Emerald

// Generated color scheme
ColorScheme.fromSeed(
  seedColor: primarySeed,
  brightness: Brightness.light,
);
```

| Color | Hex | Usage |
|-------|-----|-------|
| Primary (Emerald) | `#10B981` | Primary actions, FAB |
| Secondary (Blue) | `#3B82F6` | Secondary actions |
| Orange (Oros Brand) | `#EA580C` | Map markers, brand |
| Surface | Dynamic | Cards, sheets |
| Background | Dynamic | Page backgrounds |
| Error | `#DC2626` | Error states |

### Typography

```dart
// Using Google Fonts
import 'package:google_fonts/google_fonts.dart';

final textTheme = GoogleFonts.poppinsTextTheme();
```

| Style | Size | Weight | Usage |
|-------|------|--------|-------|
| displayLarge | 57sp | 400 | Hero text |
| headlineLarge | 32sp | 400 | Page titles |
| titleLarge | 22sp | 500 | Section headers |
| bodyLarge | 16sp | 400 | Body text |
| labelLarge | 14sp | 500 | Buttons |

### Spacing

Uses Material Design spacing (8dp base unit):

```dart
const double kSpacingXS = 4.0;
const double kSpacingSM = 8.0;
const double kSpacingMD = 16.0;
const double kSpacingLG = 24.0;
const double kSpacingXL = 32.0;
const double kSpacingXXL = 48.0;
```

### Responsive Breakpoints

```dart
class Breakpoints {
  static const double mobile = 600;
  static const double tablet = 900;
  static const double desktop = 1200;
}

// Usage with LayoutBuilder
LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth < Breakpoints.mobile) {
      return MobileLayout();
    } else if (constraints.maxWidth < Breakpoints.tablet) {
      return TabletLayout();
    } else {
      return DesktopLayout();
    }
  },
);
```

### Border Radius

```dart
const double kRadiusSM = 8.0;
const double kRadiusMD = 12.0;
const double kRadiusLG = 16.0;
const double kRadiusXL = 24.0;
const double kRadiusFull = 9999.0;
```

---

*Documentation generated for Oros (CleanKenya) Laundry Service Platform - Flutter/Android Version*
*Last Updated: December 2024*