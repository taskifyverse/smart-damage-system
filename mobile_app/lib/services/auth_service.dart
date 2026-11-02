import 'dart:convert';

import 'package:http/http.dart' as http;

import 'session_service.dart';

class AuthService {
  static const String baseUrl =
      'https://smart-damage-system.onrender.com';

  // ==================================================
  // LOGIN
  // ==================================================

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http
        .post(
          Uri.parse('$baseUrl/auth/login'),
          headers: {
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'email': email.trim(),
            'password': password,
          }),
        )
        .timeout(
          const Duration(seconds: 20),
        );

    final Map<String, dynamic> data =
        _decodeResponse(response);

    if (response.statusCode != 200) {
      throw Exception(
        _extractError(
          data,
          'Unable to sign in.',
        ),
      );
    }

    final token = data['access_token'];
    final user = data['user'];

    if (token is! String ||
        token.isEmpty ||
        user is! Map) {
      throw Exception(
        'Invalid login response from server.',
      );
    }

    final userData =
        Map<String, dynamic>.from(user);

    await SessionService.saveSession(
      token: token,
      user: userData,
    );

    return userData;
  }

  // ==================================================
  // SIGN UP
  // ==================================================

  static Future<Map<String, dynamic>> signup({
    required String fullName,
    required String email,
    required String password,
    required String flatNumber,
    required String address,
    required String buildingType,
    required String locationSensitivity,
    required double latitude,
    required double longitude,
  }) async {
    final response = await http
        .post(
          Uri.parse('$baseUrl/auth/signup'),
          headers: {
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'full_name': fullName.trim(),
            'email': email.trim(),
            'password': password,
            'flat_number': flatNumber.trim(),
            'address': address.trim(),
            'building_type': buildingType,
            'location_sensitivity':
                locationSensitivity,
            'latitude': latitude,
            'longitude': longitude,
          }),
        )
        .timeout(
          const Duration(seconds: 20),
        );

    final Map<String, dynamic> data =
        _decodeResponse(response);

    if (response.statusCode != 200) {
      throw Exception(
        _extractError(
          data,
          'Unable to create account.',
        ),
      );
    }

    final token = data['access_token'];
    final user = data['user'];

    if (token is! String ||
        token.isEmpty ||
        user is! Map) {
      throw Exception(
        'Invalid signup response from server.',
      );
    }

    final userData =
        Map<String, dynamic>.from(user);

    await SessionService.saveSession(
      token: token,
      user: userData,
    );

    return userData;
  }

  // ==================================================
  // GET CURRENT USER
  // ==================================================

  static Future<Map<String, dynamic>> getCurrentUser() async {
    final headers =
        await SessionService.getAuthHeaders();

    final response = await http
        .get(
          Uri.parse('$baseUrl/auth/me'),
          headers: headers,
        )
        .timeout(
          const Duration(seconds: 15),
        );

    final Map<String, dynamic> data =
        _decodeResponse(response);

    if (response.statusCode == 401 ||
        response.statusCode == 403) {
      await SessionService.clearSession();

      throw Exception(
        'Your session has expired. Please sign in again.',
      );
    }

    if (response.statusCode != 200) {
      throw Exception(
        _extractError(
          data,
          'Unable to load account.',
        ),
      );
    }

    final token =
        await SessionService.getToken();

    if (token != null) {
      await SessionService.saveSession(
        token: token,
        user: data,
      );
    }

    return data;
  }

  // ==================================================
  // LOGOUT
  // ==================================================

  static Future<void> logout() async {
    await SessionService.clearSession();
  }

  // ==================================================
  // RESPONSE HELPERS
  // ==================================================

  static Map<String, dynamic> _decodeResponse(
    http.Response response,
  ) {
    if (response.body.trim().isEmpty) {
      return {};
    }

    try {
      final dynamic decoded =
          jsonDecode(response.body);

      if (decoded is Map<String, dynamic>) {
        return decoded;
      }

      if (decoded is Map) {
        return Map<String, dynamic>.from(
          decoded,
        );
      }

      return {};
    } catch (_) {
      return {};
    }
  }

  static String _extractError(
    Map<String, dynamic> data,
    String fallback,
  ) {
    final detail = data['detail'];

    if (detail != null) {
      return detail.toString();
    }

    return fallback;
  }
}