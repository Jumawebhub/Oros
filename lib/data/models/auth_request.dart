import 'user_model.dart';

class LoginRequest {
  final String email;
  final String password;
  final UserRole role;

  const LoginRequest({
    required this.email,
    required this.password,
    required this.role,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'role': role.name,
    };
  }
}

class RegisterRequest {
  final String email;
  final String password;
  final String name;
  final String phone;
  final UserRole role;
  final String? address;
  // Rider specific
  final String? licenseNumber;
  final String? idNumber;
  final String? plateNumber;
  final String? motorbikeModel;
  final String? motorbikeYear;
  // Provider specific
  final String? businessName;
  final int? capacity;
  final List<String>? services;

  const RegisterRequest({
    required this.email,
    required this.password,
    required this.name,
    required this.phone,
    required this.role,
    this.address,
    this.licenseNumber,
    this.idNumber,
    this.plateNumber,
    this.motorbikeModel,
    this.motorbikeYear,
    this.businessName,
    this.capacity,
    this.services,
  });

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'email': email,
      'password': password,
      'name': name,
      'phone': phone,
      'role': role.name,
    };

    if (address != null) json['address'] = address;

    // Rider specific fields
    if (role == UserRole.rider) {
      if (licenseNumber != null) json['licenseNumber'] = licenseNumber;
      if (idNumber != null) json['idNumber'] = idNumber;
      if (plateNumber != null || motorbikeModel != null || motorbikeYear != null) {
        json['motorbikeDetails'] = {
          'plateNumber': plateNumber,
          'model': motorbikeModel,
          'year': motorbikeYear,
        };
      }
    }

    // Provider specific fields
    if (role == UserRole.provider) {
      if (businessName != null) json['businessName'] = businessName;
      if (capacity != null) json['capacity'] = capacity;
      if (services != null) json['services'] = services;
    }

    return json;
  }
}

class AuthResponse {
  final User user;
  final String accessToken;
  final String refreshToken;

  const AuthResponse({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    };
  }
}

