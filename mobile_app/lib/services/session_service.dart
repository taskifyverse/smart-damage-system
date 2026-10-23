import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SessionService {
  static const FlutterSecureStorage _storage =
      FlutterSecureStorage();

  static const String _tokenKey = 'access_token';
  static const String _userIdKey = 'user_id';
  static const String _fullNameKey = 'full_name';
  static const String _emailKey = 'email';
  static const String _roleKey = 'role';

  static const String _flatNumberKey = 'flat_number';
  static const String _addressKey = 'address';
  static const String _buildingTypeKey = 'building_type';
  static const String _locationSensitivityKey =
      'location_sensitivity';

  static const String _latitudeKey = 'latitude';
  static const String _longitudeKey = 'longitude';

  // ==================================================
  // SAVE LOGIN SESSION
  // ==================================================

  static Future<void> saveSession({
    required String token,
    required Map<String, dynamic> user,
  }) async {
    await _storage.write(
      key: _tokenKey,
      value: token,
    );

    await _storage.write(
      key: _userIdKey,
      value: user['id']?.toString(),
    );

    await _storage.write(
      key: _fullNameKey,
      value: user['full_name']?.toString(),
    );

    await _storage.write(
      key: _emailKey,
      value: user['email']?.toString(),
    );

    await _storage.write(
      key: _roleKey,
      value: user['role']?.toString(),
    );

    await _storage.write(
      key: _flatNumberKey,
      value: user['flat_number']?.toString(),
    );

    await _storage.write(
      key: _addressKey,
      value: user['address']?.toString(),
    );

    await _storage.write(
      key: _buildingTypeKey,
      value: user['building_type']?.toString(),
    );

    await _storage.write(
      key: _locationSensitivityKey,
      value: user['location_sensitivity']?.toString(),
    );

    await _storage.write(
      key: _latitudeKey,
      value: user['latitude']?.toString(),
    );

    await _storage.write(
      key: _longitudeKey,
      value: user['longitude']?.toString(),
    );
  }

  // ==================================================
  // TOKEN
  // ==================================================

  static Future<String?> getToken() {
    return _storage.read(
      key: _tokenKey,
    );
  }

  // ==================================================
  // USER ID
  // ==================================================

  static Future<int?> getUserId() async {
    final value = await _storage.read(
      key: _userIdKey,
    );

    return int.tryParse(value ?? '');
  }

  // ==================================================
  // BASIC USER INFORMATION
  // ==================================================

  static Future<String?> getFullName() {
    return _storage.read(
      key: _fullNameKey,
    );
  }

  static Future<String?> getEmail() {
    return _storage.read(
      key: _emailKey,
    );
  }

  static Future<String?> getRole() {
    return _storage.read(
      key: _roleKey,
    );
  }

  // ==================================================
  // SAVED PROPERTY INFORMATION
  // ==================================================

  static Future<String?> getFlatNumber() {
    return _storage.read(
      key: _flatNumberKey,
    );
  }

  static Future<String?> getAddress() {
    return _storage.read(
      key: _addressKey,
    );
  }

  static Future<String?> getBuildingType() {
    return _storage.read(
      key: _buildingTypeKey,
    );
  }

  static Future<String?> getLocationSensitivity() {
    return _storage.read(
      key: _locationSensitivityKey,
    );
  }

  static Future<double?> getLatitude() async {
    final value = await _storage.read(
      key: _latitudeKey,
    );

    return double.tryParse(value ?? '');
  }

  static Future<double?> getLongitude() async {
    final value = await _storage.read(
      key: _longitudeKey,
    );

    return double.tryParse(value ?? '');
  }

  // ==================================================
  // AUTHENTICATION STATE
  // ==================================================

  static Future<bool> isLoggedIn() async {
    final token = await getToken();

    return token != null && token.isNotEmpty;
  }

  static Future<bool> isAdmin() async {
    final role = await getRole();

    return role?.toLowerCase() == 'admin';
  }

  // ==================================================
  // AUTHORIZATION HEADER
  // ==================================================

  static Future<Map<String, String>> getAuthHeaders({
    bool json = false,
  }) async {
    final token = await getToken();

    if (token == null || token.isEmpty) {
      throw Exception(
        'Authentication session not found. Please sign in again.',
      );
    }

    return {
      'Authorization': 'Bearer $token',
      if (json) 'Content-Type': 'application/json',
    };
  }

  // ==================================================
  // LOGOUT
  // ==================================================

  static Future<void> clearSession() async {
    await _storage.deleteAll();
  }
}