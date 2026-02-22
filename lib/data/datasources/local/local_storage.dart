import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../../models/user_model.dart';

class LocalStorage {
  static const String _boxName = 'oros_storage';
  static const String _userKey = 'user';
  static const String _tokenKey = 'auth_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _themeKey = 'theme_mode';
  static const String _onboardingKey = 'onboarding_complete';

  Box<dynamic>? _box;

  Future<void> init() async {
    if (!Hive.isBoxOpen(_boxName)) {
      _box = await Hive.openBox(_boxName);
    } else {
      _box = Hive.box(_boxName);
    }
  }

  bool get isInitialized => _box != null && _box!.isOpen;

  // User methods
  Future<void> saveUser(User user) async {
    await _box?.put(_userKey, jsonEncode(user.toJson()));
  }

  User? getUser() {
    final userJson = _box?.get(_userKey) as String?;
    if (userJson != null) {
      return User.fromJson(jsonDecode(userJson) as Map<String, dynamic>);
    }
    return null;
  }

  Future<void> deleteUser() async {
    await _box?.delete(_userKey);
  }

  // Token methods
  Future<void> saveToken(String token) async {
    await _box?.put(_tokenKey, token);
  }

  String? getToken() {
    return _box?.get(_tokenKey) as String?;
  }

  Future<void> deleteToken() async {
    await _box?.delete(_tokenKey);
  }

  // Refresh token methods
  Future<void> saveRefreshToken(String token) async {
    await _box?.put(_refreshTokenKey, token);
  }

  String? getRefreshToken() {
    return _box?.get(_refreshTokenKey) as String?;
  }

  Future<void> deleteRefreshToken() async {
    await _box?.delete(_refreshTokenKey);
  }

  // Theme methods
  Future<void> saveThemeMode(String mode) async {
    await _box?.put(_themeKey, mode);
  }

  String? getThemeMode() {
    return _box?.get(_themeKey) as String?;
  }

  // Onboarding methods
  Future<void> setOnboardingComplete(bool complete) async {
    await _box?.put(_onboardingKey, complete);
  }

  bool isOnboardingComplete() {
    return _box?.get(_onboardingKey, defaultValue: false) as bool? ?? false;
  }

  // Clear all data
  Future<void> clear() async {
    await _box?.clear();
  }

  // Clear auth data only
  Future<void> clearAuth() async {
    await deleteUser();
    await deleteToken();
    await deleteRefreshToken();
  }
}
