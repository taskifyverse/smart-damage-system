
// // // // // // // import 'dart:convert';

// // // // // // // import 'package:http/http.dart' as http;

// // // // // // // import '../models/report.dart';
// // // // // // // import 'session_service.dart';

// // // // // // // class ApiService {
// // // // // // //   // ==================================================
// // // // // // //   // BASE URL
// // // // // // //   // ==================================================

// // // // // // //   static const String baseUrl =
// // // // // // //       'http://192.168.100.82:8000';

// // // // // // //   // ==================================================
// // // // // // //   // AUTH HEADERS
// // // // // // //   // ==================================================

// // // // // // //   static Future<Map<String, String>> _authHeaders() async {
// // // // // // //     final token = await SessionService.getToken();

// // // // // // //     if (token == null || token.trim().isEmpty) {
// // // // // // //       throw Exception(
// // // // // // //         'Authentication session not found. Please sign in again.',
// // // // // // //       );
// // // // // // //     }

// // // // // // //     return {
// // // // // // //       'Accept': 'application/json',
// // // // // // //       'Content-Type': 'application/json',
// // // // // // //       'Authorization': 'Bearer $token',
// // // // // // //     };
// // // // // // //   }

// // // // // // //   // ==================================================
// // // // // // //   // RESPONSE HANDLER
// // // // // // //   // ==================================================

// // // // // // //   static dynamic _decodeResponse(
// // // // // // //     http.Response response,
// // // // // // //   ) {
// // // // // // //     dynamic data;

// // // // // // //     try {
// // // // // // //       if (response.body.trim().isNotEmpty) {
// // // // // // //         data = jsonDecode(response.body);
// // // // // // //       }
// // // // // // //     } catch (_) {
// // // // // // //       data = null;
// // // // // // //     }

// // // // // // //     // Successful response
// // // // // // //     if (response.statusCode >= 200 &&
// // // // // // //         response.statusCode < 300) {
// // // // // // //       return data;
// // // // // // //     }

// // // // // // //     // Default error
// // // // // // //     String message =
// // // // // // //         'Request failed (${response.statusCode}).';

// // // // // // //     // FastAPI normally returns:
// // // // // // //     // {"detail": "..."}
// // // // // // //     if (data is Map && data['detail'] != null) {
// // // // // // //       message = data['detail'].toString();
// // // // // // //     } else if (response.body.trim().isNotEmpty) {
// // // // // // //       message = response.body;
// // // // // // //     }

// // // // // // //     throw Exception(message);
// // // // // // //   }

// // // // // // //   // ==================================================
// // // // // // //   // DAMAGE IMAGE URL
// // // // // // //   // ==================================================

// // // // // // //   static String? getDamageImageUrl(
// // // // // // //     String? imagePath,
// // // // // // //   ) {
// // // // // // //     if (imagePath == null ||
// // // // // // //         imagePath.trim().isEmpty) {
// // // // // // //       return null;
// // // // // // //     }

// // // // // // //     String normalized =
// // // // // // //         imagePath.trim().replaceAll('\\', '/');

// // // // // // //     if (normalized.startsWith('http://') ||
// // // // // // //         normalized.startsWith('https://')) {
// // // // // // //       return normalized;
// // // // // // //     }

// // // // // // //     final uploadsIndex =
// // // // // // //         normalized.indexOf('uploads/');

// // // // // // //     if (uploadsIndex >= 0) {
// // // // // // //       normalized =
// // // // // // //           normalized.substring(uploadsIndex);
// // // // // // //     } else {
// // // // // // //       normalized =
// // // // // // //           'uploads/${normalized.split('/').last}';
// // // // // // //     }

// // // // // // //     return '$baseUrl/$normalized';
// // // // // // //   }

// // // // // // //   // ==================================================
// // // // // // //   // USER
// // // // // // //   // SUBMIT DAMAGE REPORT
// // // // // // //   // ==================================================

// // // // // // //   static Future<Map<String, dynamic>> submitReport({
// // // // // // //     required String imagePath,
// // // // // // //     required String address,
// // // // // // //     required double latitude,
// // // // // // //     required double longitude,
// // // // // // //     required String buildingType,
// // // // // // //     required String locationSensitivity,
// // // // // // //     required String observedCondition,
// // // // // // //     String description = '',
// // // // // // //   }) async {
// // // // // // //     final token = await SessionService.getToken();

// // // // // // //     if (token == null || token.trim().isEmpty) {
// // // // // // //       throw Exception(
// // // // // // //         'Authentication session not found. Please sign in again.',
// // // // // // //       );
// // // // // // //     }

// // // // // // //     final request = http.MultipartRequest(
// // // // // // //       'POST',
// // // // // // //       Uri.parse('$baseUrl/report'),
// // // // // // //     );

// // // // // // //     request.headers['Authorization'] = 'Bearer $token';
// // // // // // //     request.headers['Accept'] = 'application/json';

// // // // // // //     request.fields['address'] = address;
// // // // // // //     request.fields['latitude'] = latitude.toString();
// // // // // // //     request.fields['longitude'] = longitude.toString();
// // // // // // //     request.fields['building_type'] = buildingType;
// // // // // // //     request.fields['location_sensitivity'] = locationSensitivity;
// // // // // // //     request.fields['observed_condition'] = observedCondition;
// // // // // // //     request.fields['description'] = description.trim();

// // // // // // //     request.files.add(
// // // // // // //       await http.MultipartFile.fromPath(
// // // // // // //         'file',
// // // // // // //         imagePath,
// // // // // // //       ),
// // // // // // //     );

// // // // // // //     final streamedResponse =
// // // // // // //         await request.send().timeout(
// // // // // // //       const Duration(seconds: 60),
// // // // // // //     );

// // // // // // //     final response =
// // // // // // //         await http.Response.fromStream(
// // // // // // //       streamedResponse,
// // // // // // //     );

// // // // // // //     final data = _decodeResponse(response);

// // // // // // //     if (data is Map) {
// // // // // // //       return Map<String, dynamic>.from(data);
// // // // // // //     }

// // // // // // //     throw Exception(
// // // // // // //       'Invalid report response from server.',
// // // // // // //     );
// // // // // // //   }

// // // // // // //   // ==================================================
// // // // // // //   // USER
// // // // // // //   // GET MY REPORTS
// // // // // // //   // ==================================================

// // // // // // //   static Future<List<DamageReport>>
// // // // // // //       getMyReports() async {
// // // // // // //     final headers = await _authHeaders();

// // // // // // //     final response = await http
// // // // // // //         .get(
// // // // // // //           Uri.parse(
// // // // // // //             '$baseUrl/reports/me',
// // // // // // //           ),
// // // // // // //           headers: headers,
// // // // // // //         )
// // // // // // //         .timeout(
// // // // // // //           const Duration(
// // // // // // //             seconds: 30,
// // // // // // //           ),
// // // // // // //         );

// // // // // // //     final data = _decodeResponse(response);

// // // // // // //     if (data is List) {
// // // // // // //       return data
// // // // // // //           .map(
// // // // // // //             (item) => DamageReport.fromJson(
// // // // // // //               Map<String, dynamic>.from(
// // // // // // //                 item,
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //           )
// // // // // // //           .toList();
// // // // // // //     }

// // // // // // //     throw Exception(
// // // // // // //       'Invalid reports response from server.',
// // // // // // //     );
// // // // // // //   }

// // // // // // //   // ==================================================
// // // // // // //   // USER
// // // // // // //   // GET ONE OF MY REPORTS
// // // // // // //   // ==================================================

// // // // // // //   static Future<Map<String, dynamic>>
// // // // // // //       getMyReport(
// // // // // // //     int reportId,
// // // // // // //   ) async {
// // // // // // //     final headers = await _authHeaders();

// // // // // // //     final response = await http
// // // // // // //         .get(
// // // // // // //           Uri.parse(
// // // // // // //             '$baseUrl/reports/me/$reportId',
// // // // // // //           ),
// // // // // // //           headers: headers,
// // // // // // //         )
// // // // // // //         .timeout(
// // // // // // //           const Duration(
// // // // // // //             seconds: 30,
// // // // // // //           ),
// // // // // // //         );

// // // // // // //     final data = _decodeResponse(response);

// // // // // // //     if (data is Map) {
// // // // // // //       return Map<String, dynamic>.from(
// // // // // // //         data,
// // // // // // //       );
// // // // // // //     }

// // // // // // //     throw Exception(
// // // // // // //       'Invalid report response from server.',
// // // // // // //     );
// // // // // // //   }

// // // // // // // // ==================================================
// // // // // // // // USER
// // // // // // // // REPORT SAME DAMAGE AGAIN
// // // // // // // // ==================================================

// // // // // // // static Future<Map<String, dynamic>>
// // // // // // //     reportAgain(
// // // // // // //   int reportId,
// // // // // // // ) async {
// // // // // // //   final headers =
// // // // // // //       await _authHeaders();

// // // // // // //   final response = await http
// // // // // // //       .post(
// // // // // // //         Uri.parse(
// // // // // // //           '$baseUrl/reports/me/$reportId/report-again',
// // // // // // //         ),
// // // // // // //         headers: headers,
// // // // // // //       )
// // // // // // //       .timeout(
// // // // // // //         const Duration(
// // // // // // //           seconds: 30,
// // // // // // //         ),
// // // // // // //       );

// // // // // // //   final data =
// // // // // // //       _decodeResponse(response);

// // // // // // //   if (data is Map) {
// // // // // // //     return Map<String, dynamic>.from(
// // // // // // //       data,
// // // // // // //     );
// // // // // // //   }

// // // // // // //   throw Exception(
// // // // // // //     'Invalid report-again response from server.',
// // // // // // //   );
// // // // // // // }
// // // // // // //   // ==================================================
// // // // // // //   // ADMIN
// // // // // // //   // GET ALL REPORTS
// // // // // // //   // ==================================================

// // // // // // //   static Future<List<DamageReport>>
// // // // // // //       getAdminReports() async {
// // // // // // //     final headers = await _authHeaders();

// // // // // // //     final response = await http
// // // // // // //         .get(
// // // // // // //           Uri.parse(
// // // // // // //             '$baseUrl/admin/reports',
// // // // // // //           ),
// // // // // // //           headers: headers,
// // // // // // //         )
// // // // // // //         .timeout(
// // // // // // //           const Duration(
// // // // // // //             seconds: 30,
// // // // // // //           ),
// // // // // // //         );

// // // // // // //     final data = _decodeResponse(response);

// // // // // // //     if (data is List) {
// // // // // // //       return data
// // // // // // //           .map(
// // // // // // //             (item) => DamageReport.fromJson(
// // // // // // //               Map<String, dynamic>.from(
// // // // // // //                 item,
// // // // // // //               ),
// // // // // // //             ),
// // // // // // //           )
// // // // // // //           .toList();
// // // // // // //     }

// // // // // // //     throw Exception(
// // // // // // //       'Invalid reports response from server.',
// // // // // // //     );
// // // // // // //   }

// // // // // // //   // ==================================================
// // // // // // //   // ADMIN
// // // // // // //   // GET SINGLE REPORT
// // // // // // //   // ==================================================

// // // // // // //   static Future<Map<String, dynamic>>
// // // // // // //       getAdminReport(
// // // // // // //     int reportId,
// // // // // // //   ) async {
// // // // // // //     final headers = await _authHeaders();

// // // // // // //     final response = await http
// // // // // // //         .get(
// // // // // // //           Uri.parse(
// // // // // // //             '$baseUrl/admin/reports/$reportId',
// // // // // // //           ),
// // // // // // //           headers: headers,
// // // // // // //         )
// // // // // // //         .timeout(
// // // // // // //           const Duration(
// // // // // // //             seconds: 30,
// // // // // // //           ),
// // // // // // //         );

// // // // // // //     final data = _decodeResponse(response);

// // // // // // //     if (data is Map) {
// // // // // // //       return Map<String, dynamic>.from(
// // // // // // //         data,
// // // // // // //       );
// // // // // // //     }

// // // // // // //     throw Exception(
// // // // // // //       'Invalid report response from server.',
// // // // // // //     );
// // // // // // //   }

// // // // // // //   // ==================================================
// // // // // // //   // ADMIN
// // // // // // //   // GET DASHBOARD SUMMARY
// // // // // // //   // ==================================================

// // // // // // //   static Future<Map<String, dynamic>>
// // // // // // //       getAdminSummary() async {
// // // // // // //     final headers = await _authHeaders();

// // // // // // //     final response = await http
// // // // // // //         .get(
// // // // // // //           Uri.parse(
// // // // // // //             '$baseUrl/admin/summary',
// // // // // // //           ),
// // // // // // //           headers: headers,
// // // // // // //         )
// // // // // // //         .timeout(
// // // // // // //           const Duration(
// // // // // // //             seconds: 30,
// // // // // // //           ),
// // // // // // //         );

// // // // // // //     final data = _decodeResponse(response);

// // // // // // //     if (data is Map) {
// // // // // // //       return Map<String, dynamic>.from(
// // // // // // //         data,
// // // // // // //       );
// // // // // // //     }

// // // // // // //     throw Exception(
// // // // // // //       'Invalid admin summary response from server.',
// // // // // // //     );
// // // // // // //   }

// // // // // // //   // ==================================================
// // // // // // //   // ADMIN
// // // // // // //   // UPDATE REPORT STATUS
// // // // // // //   // ==================================================

// // // // // // //   static Future<Map<String, dynamic>>
// // // // // // //       updateReportStatus(
// // // // // // //     int reportId,
// // // // // // //     String status,
// // // // // // //   ) async {
// // // // // // //     final headers = await _authHeaders();

// // // // // // //     final response = await http
// // // // // // //         .patch(
// // // // // // //           Uri.parse(
// // // // // // //             '$baseUrl/admin/reports/$reportId/status',
// // // // // // //           ),
// // // // // // //           headers: headers,
// // // // // // //           body: jsonEncode({
// // // // // // //             'status': status,
// // // // // // //           }),
// // // // // // //         )
// // // // // // //         .timeout(
// // // // // // //           const Duration(
// // // // // // //             seconds: 30,
// // // // // // //           ),
// // // // // // //         );

// // // // // // //     final data = _decodeResponse(response);

// // // // // // //     if (data is Map) {
// // // // // // //       return Map<String, dynamic>.from(
// // // // // // //         data,
// // // // // // //       );
// // // // // // //     }

// // // // // // //     throw Exception(
// // // // // // //       'Invalid status update response from server.',
// // // // // // //     );
// // // // // // //   }

// // // // // // //   // ==================================================
// // // // // // //   // EXISTING ADMIN SCREENS
// // // // // // //   // BACKWARD COMPATIBILITY
// // // // // // //   // ==================================================
// // // // // // //   //
// // // // // // //   // Your existing:
// // // // // // //   // - report_history_screen.dart
// // // // // // //   // - map_screen.dart
// // // // // // //   //
// // // // // // //   // currently call:
// // // // // // //   //
// // // // // // //   // ApiService.getReports()
// // // // // // //   //
// // // // // // //   // We keep this method so those screens continue
// // // // // // //   // working without modification.
// // // // // // //   //
// // // // // // //   // It now securely uses:
// // // // // // //   //
// // // // // // //   // GET /admin/reports
// // // // // // //   //
// // // // // // //   // instead of the old public GET /reports.
// // // // // // //   // ==================================================

// // // // // // //   static Future<List<DamageReport>>
// // // // // // //       getReports() async {
// // // // // // //     return getAdminReports();
// // // // // // //   }
// // // // // // // }


// // // // // // import 'dart:convert';

// // // // // // import 'package:http/http.dart' as http;

// // // // // // import '../models/report.dart';
// // // // // // import 'session_service.dart';

// // // // // // class ApiService {
// // // // // //   // ==================================================
// // // // // //   // BASE URL
// // // // // //   // ==================================================

// // // // // //   static const String baseUrl =
// // // // // //       'http://192.168.100.82:8000';

// // // // // //   // ==================================================
// // // // // //   // AUTH HEADERS
// // // // // //   // ==================================================

// // // // // //   static Future<Map<String, String>> _authHeaders() async {
// // // // // //     final token = await SessionService.getToken();

// // // // // //     if (token == null || token.trim().isEmpty) {
// // // // // //       throw Exception(
// // // // // //         'Authentication session not found. Please sign in again.',
// // // // // //       );
// // // // // //     }

// // // // // //     return {
// // // // // //       'Accept': 'application/json',
// // // // // //       'Content-Type': 'application/json',
// // // // // //       'Authorization': 'Bearer $token',
// // // // // //     };
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // RESPONSE HANDLER
// // // // // //   // ==================================================

// // // // // //   static dynamic _decodeResponse(
// // // // // //     http.Response response,
// // // // // //   ) {
// // // // // //     dynamic data;

// // // // // //     try {
// // // // // //       if (response.body.trim().isNotEmpty) {
// // // // // //         data = jsonDecode(response.body);
// // // // // //       }
// // // // // //     } catch (_) {
// // // // // //       data = null;
// // // // // //     }

// // // // // //     // Successful response
// // // // // //     if (response.statusCode >= 200 &&
// // // // // //         response.statusCode < 300) {
// // // // // //       return data;
// // // // // //     }

// // // // // //     // Default error
// // // // // //     String message =
// // // // // //         'Request failed (${response.statusCode}).';

// // // // // //     // FastAPI normally returns:
// // // // // //     // {"detail": "..."}
// // // // // //     if (data is Map && data['detail'] != null) {
// // // // // //       message = data['detail'].toString();
// // // // // //     } else if (response.body.trim().isNotEmpty) {
// // // // // //       message = response.body;
// // // // // //     }

// // // // // //     throw Exception(message);
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // DAMAGE IMAGE URL
// // // // // //   // ==================================================

// // // // // //   static String? getDamageImageUrl(
// // // // // //     String? imagePath,
// // // // // //   ) {
// // // // // //     if (imagePath == null ||
// // // // // //         imagePath.trim().isEmpty) {
// // // // // //       return null;
// // // // // //     }

// // // // // //     String normalized =
// // // // // //         imagePath.trim().replaceAll('\\', '/');

// // // // // //     if (normalized.startsWith('http://') ||
// // // // // //         normalized.startsWith('https://')) {
// // // // // //       return normalized;
// // // // // //     }

// // // // // //     final uploadsIndex =
// // // // // //         normalized.indexOf('uploads/');

// // // // // //     if (uploadsIndex >= 0) {
// // // // // //       normalized =
// // // // // //           normalized.substring(uploadsIndex);
// // // // // //     } else {
// // // // // //       normalized =
// // // // // //           'uploads/${normalized.split('/').last}';
// // // // // //     }

// // // // // //     return '$baseUrl/$normalized';
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // USER
// // // // // //   // SUBMIT DAMAGE REPORT
// // // // // //   // ==================================================

// // // // // //   static Future<Map<String, dynamic>> submitReport({
// // // // // //     required String imagePath,
// // // // // //     required String address,
// // // // // //     required double latitude,
// // // // // //     required double longitude,
// // // // // //     required String buildingType,
// // // // // //     required String locationSensitivity,
// // // // // //     required String observedCondition,
// // // // // //     String description = '',
// // // // // //   }) async {
// // // // // //     final token = await SessionService.getToken();

// // // // // //     if (token == null || token.trim().isEmpty) {
// // // // // //       throw Exception(
// // // // // //         'Authentication session not found. Please sign in again.',
// // // // // //       );
// // // // // //     }

// // // // // //     final request = http.MultipartRequest(
// // // // // //       'POST',
// // // // // //       Uri.parse('$baseUrl/report'),
// // // // // //     );

// // // // // //     request.headers['Authorization'] = 'Bearer $token';
// // // // // //     request.headers['Accept'] = 'application/json';

// // // // // //     request.fields['address'] = address;
// // // // // //     request.fields['latitude'] = latitude.toString();
// // // // // //     request.fields['longitude'] = longitude.toString();
// // // // // //     request.fields['building_type'] = buildingType;
// // // // // //     request.fields['location_sensitivity'] = locationSensitivity;
// // // // // //     request.fields['observed_condition'] = observedCondition;
// // // // // //     request.fields['description'] = description.trim();

// // // // // //     request.files.add(
// // // // // //       await http.MultipartFile.fromPath(
// // // // // //         'file',
// // // // // //         imagePath,
// // // // // //       ),
// // // // // //     );

// // // // // //     final streamedResponse =
// // // // // //         await request.send().timeout(
// // // // // //       const Duration(seconds: 60),
// // // // // //     );

// // // // // //     final response =
// // // // // //         await http.Response.fromStream(
// // // // // //       streamedResponse,
// // // // // //     );

// // // // // //     final data = _decodeResponse(response);

// // // // // //     if (data is Map) {
// // // // // //       return Map<String, dynamic>.from(data);
// // // // // //     }

// // // // // //     throw Exception(
// // // // // //       'Invalid report response from server.',
// // // // // //     );
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // USER
// // // // // //   // GET MY REPORTS
// // // // // //   // ==================================================

// // // // // //   static Future<List<DamageReport>>
// // // // // //       getMyReports() async {
// // // // // //     final headers = await _authHeaders();

// // // // // //     final response = await http
// // // // // //         .get(
// // // // // //           Uri.parse(
// // // // // //             '$baseUrl/reports/me',
// // // // // //           ),
// // // // // //           headers: headers,
// // // // // //         )
// // // // // //         .timeout(
// // // // // //           const Duration(
// // // // // //             seconds: 30,
// // // // // //           ),
// // // // // //         );

// // // // // //     final data = _decodeResponse(response);

// // // // // //     if (data is List) {
// // // // // //       return data
// // // // // //           .map(
// // // // // //             (item) => DamageReport.fromJson(
// // // // // //               Map<String, dynamic>.from(
// // // // // //                 item,
// // // // // //               ),
// // // // // //             ),
// // // // // //           )
// // // // // //           .toList();
// // // // // //     }

// // // // // //     throw Exception(
// // // // // //       'Invalid reports response from server.',
// // // // // //     );
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // USER
// // // // // //   // GET ONE OF MY REPORTS
// // // // // //   // ==================================================

// // // // // //   static Future<Map<String, dynamic>>
// // // // // //       getMyReport(
// // // // // //     int reportId,
// // // // // //   ) async {
// // // // // //     final headers = await _authHeaders();

// // // // // //     final response = await http
// // // // // //         .get(
// // // // // //           Uri.parse(
// // // // // //             '$baseUrl/reports/me/$reportId',
// // // // // //           ),
// // // // // //           headers: headers,
// // // // // //         )
// // // // // //         .timeout(
// // // // // //           const Duration(
// // // // // //             seconds: 30,
// // // // // //           ),
// // // // // //         );

// // // // // //     final data = _decodeResponse(response);

// // // // // //     if (data is Map) {
// // // // // //       return Map<String, dynamic>.from(
// // // // // //         data,
// // // // // //       );
// // // // // //     }

// // // // // //     throw Exception(
// // // // // //       'Invalid report response from server.',
// // // // // //     );
// // // // // //   }

// // // // // // // ==================================================
// // // // // // // USER
// // // // // // // REPORT SAME DAMAGE AGAIN
// // // // // // // ==================================================

// // // // // // static Future<Map<String, dynamic>>
// // // // // //     reportAgain(
// // // // // //   int reportId,
// // // // // // ) async {
// // // // // //   final headers =
// // // // // //       await _authHeaders();

// // // // // //   final response = await http
// // // // // //       .post(
// // // // // //         Uri.parse(
// // // // // //           '$baseUrl/reports/me/$reportId/report-again',
// // // // // //         ),
// // // // // //         headers: headers,
// // // // // //       )
// // // // // //       .timeout(
// // // // // //         const Duration(
// // // // // //           seconds: 30,
// // // // // //         ),
// // // // // //       );

// // // // // //   final data =
// // // // // //       _decodeResponse(response);

// // // // // //   if (data is Map) {
// // // // // //     return Map<String, dynamic>.from(
// // // // // //       data,
// // // // // //     );
// // // // // //   }

// // // // // //   throw Exception(
// // // // // //     'Invalid report-again response from server.',
// // // // // //   );
// // // // // // }
// // // // // //   // ==================================================
// // // // // //   // ADMIN
// // // // // //   // GET ALL REPORTS
// // // // // //   // ==================================================

// // // // // //   static Future<List<DamageReport>>
// // // // // //       getAdminReports() async {
// // // // // //     final headers = await _authHeaders();

// // // // // //     final response = await http
// // // // // //         .get(
// // // // // //           Uri.parse(
// // // // // //             '$baseUrl/admin/reports',
// // // // // //           ),
// // // // // //           headers: headers,
// // // // // //         )
// // // // // //         .timeout(
// // // // // //           const Duration(
// // // // // //             seconds: 30,
// // // // // //           ),
// // // // // //         );

// // // // // //     final data = _decodeResponse(response);

// // // // // //     if (data is List) {
// // // // // //       return data
// // // // // //           .map(
// // // // // //             (item) => DamageReport.fromJson(
// // // // // //               Map<String, dynamic>.from(
// // // // // //                 item,
// // // // // //               ),
// // // // // //             ),
// // // // // //           )
// // // // // //           .toList();
// // // // // //     }

// // // // // //     throw Exception(
// // // // // //       'Invalid reports response from server.',
// // // // // //     );
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // ADMIN
// // // // // //   // GET SINGLE REPORT
// // // // // //   // ==================================================

// // // // // //   static Future<Map<String, dynamic>>
// // // // // //       getAdminReport(
// // // // // //     int reportId,
// // // // // //   ) async {
// // // // // //     final headers = await _authHeaders();

// // // // // //     final response = await http
// // // // // //         .get(
// // // // // //           Uri.parse(
// // // // // //             '$baseUrl/admin/reports/$reportId',
// // // // // //           ),
// // // // // //           headers: headers,
// // // // // //         )
// // // // // //         .timeout(
// // // // // //           const Duration(
// // // // // //             seconds: 30,
// // // // // //           ),
// // // // // //         );

// // // // // //     final data = _decodeResponse(response);

// // // // // //     if (data is Map) {
// // // // // //       return Map<String, dynamic>.from(
// // // // // //         data,
// // // // // //       );
// // // // // //     }

// // // // // //     throw Exception(
// // // // // //       'Invalid report response from server.',
// // // // // //     );
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // ADMIN
// // // // // //   // GET DASHBOARD SUMMARY
// // // // // //   // ==================================================

// // // // // //   static Future<Map<String, dynamic>>
// // // // // //       getAdminSummary() async {
// // // // // //     final headers = await _authHeaders();

// // // // // //     final response = await http
// // // // // //         .get(
// // // // // //           Uri.parse(
// // // // // //             '$baseUrl/admin/summary',
// // // // // //           ),
// // // // // //           headers: headers,
// // // // // //         )
// // // // // //         .timeout(
// // // // // //           const Duration(
// // // // // //             seconds: 30,
// // // // // //           ),
// // // // // //         );

// // // // // //     final data = _decodeResponse(response);

// // // // // //     if (data is Map) {
// // // // // //       return Map<String, dynamic>.from(
// // // // // //         data,
// // // // // //       );
// // // // // //     }

// // // // // //     throw Exception(
// // // // // //       'Invalid admin summary response from server.',
// // // // // //     );
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // ADMIN
// // // // // //   // UPDATE REPORT STATUS
// // // // // //   // ==================================================

// // // // // //   static Future<Map<String, dynamic>>
// // // // // //       updateReportStatus(
// // // // // //     int reportId,
// // // // // //     String status,
// // // // // //   ) async {
// // // // // //     final headers = await _authHeaders();

// // // // // //     final response = await http
// // // // // //         .patch(
// // // // // //           Uri.parse(
// // // // // //             '$baseUrl/admin/reports/$reportId/status',
// // // // // //           ),
// // // // // //           headers: headers,
// // // // // //           body: jsonEncode({
// // // // // //             'status': status,
// // // // // //           }),
// // // // // //         )
// // // // // //         .timeout(
// // // // // //           const Duration(
// // // // // //             seconds: 30,
// // // // // //           ),
// // // // // //         );

// // // // // //     final data = _decodeResponse(response);

// // // // // //     if (data is Map) {
// // // // // //       return Map<String, dynamic>.from(
// // // // // //         data,
// // // // // //       );
// // // // // //     }

// // // // // //     throw Exception(
// // // // // //       'Invalid status update response from server.',
// // // // // //     );
// // // // // //   }

// // // // // //   // ==================================================
// // // // // //   // EXISTING ADMIN SCREENS
// // // // // //   // BACKWARD COMPATIBILITY
// // // // // //   // ==================================================
// // // // // //   //
// // // // // //   // Your existing:
// // // // // //   // - report_history_screen.dart
// // // // // //   // - map_screen.dart
// // // // // //   //
// // // // // //   // currently call:
// // // // // //   //
// // // // // //   // ApiService.getReports()
// // // // // //   //
// // // // // //   // We keep this method so those screens continue
// // // // // //   // working without modification.
// // // // // //   //
// // // // // //   // It now securely uses:
// // // // // //   //
// // // // // //   // GET /admin/reports
// // // // // //   //
// // // // // //   // instead of the old public GET /reports.
// // // // // //   // ==================================================

// // // // // //   static Future<List<DamageReport>>
// // // // // //       getReports() async {
// // // // // //     return getAdminReports();
// // // // // //   }
// // // // // // }


// // // // // import 'dart:convert';

// // // // // import 'package:http/http.dart' as http;

// // // // // import '../models/report.dart';
// // // // // import 'session_service.dart';

// // // // // class ApiService {
// // // // //   // ==================================================
// // // // //   // BASE URL
// // // // //   // ==================================================

// // // // //   static const String baseUrl =
// // // // //       'http://192.168.100.82:8000';

// // // // //   // ==================================================
// // // // //   // AUTH HEADERS
// // // // //   // ==================================================

// // // // //   static Future<Map<String, String>> _authHeaders() async {
// // // // //     final token = await SessionService.getToken();

// // // // //     if (token == null || token.trim().isEmpty) {
// // // // //       throw Exception(
// // // // //         'Authentication session not found. Please sign in again.',
// // // // //       );
// // // // //     }

// // // // //     return {
// // // // //       'Accept': 'application/json',
// // // // //       'Content-Type': 'application/json',
// // // // //       'Authorization': 'Bearer $token',
// // // // //     };
// // // // //   }

// // // // //   // ==================================================
// // // // //   // RESPONSE HANDLER
// // // // //   // ==================================================

// // // // //   static dynamic _decodeResponse(
// // // // //     http.Response response,
// // // // //   ) {
// // // // //     dynamic data;

// // // // //     try {
// // // // //       if (response.body.trim().isNotEmpty) {
// // // // //         data = jsonDecode(response.body);
// // // // //       }
// // // // //     } catch (_) {
// // // // //       data = null;
// // // // //     }

// // // // //     // Successful response
// // // // //     if (response.statusCode >= 200 &&
// // // // //         response.statusCode < 300) {
// // // // //       return data;
// // // // //     }

// // // // //     // Default error
// // // // //     String message =
// // // // //         'Request failed (${response.statusCode}).';

// // // // //     // FastAPI normally returns:
// // // // //     // {"detail": "..."}
// // // // //     if (data is Map && data['detail'] != null) {
// // // // //       message = data['detail'].toString();
// // // // //     } else if (response.body.trim().isNotEmpty) {
// // // // //       message = response.body;
// // // // //     }

// // // // //     throw Exception(message);
// // // // //   }

// // // // //   // ==================================================
// // // // //   // DAMAGE IMAGE URL
// // // // //   // ==================================================

// // // // //   static String? getDamageImageUrl(
// // // // //     String? imagePath,
// // // // //   ) {
// // // // //     if (imagePath == null ||
// // // // //         imagePath.trim().isEmpty) {
// // // // //       return null;
// // // // //     }

// // // // //     String normalized =
// // // // //         imagePath.trim().replaceAll('\\', '/');

// // // // //     if (normalized.startsWith('http://') ||
// // // // //         normalized.startsWith('https://')) {
// // // // //       return normalized;
// // // // //     }

// // // // //     final uploadsIndex =
// // // // //         normalized.indexOf('uploads/');

// // // // //     if (uploadsIndex >= 0) {
// // // // //       normalized =
// // // // //           normalized.substring(uploadsIndex);
// // // // //     } else {
// // // // //       normalized =
// // // // //           'uploads/${normalized.split('/').last}';
// // // // //     }

// // // // //     return '$baseUrl/$normalized';
// // // // //   }

// // // // //   // ==================================================
// // // // //   // USER
// // // // //   // SUBMIT DAMAGE REPORT
// // // // //   // ==================================================

// // // // //   static Future<Map<String, dynamic>> submitReport({
// // // // //     required String imagePath,
// // // // //     required String address,
// // // // //     required double latitude,
// // // // //     required double longitude,
// // // // //     required String buildingType,
// // // // //     required String locationSensitivity,
// // // // //     required String observedCondition,
// // // // //     String description = '',
// // // // //   }) async {
// // // // //     final token = await SessionService.getToken();

// // // // //     if (token == null || token.trim().isEmpty) {
// // // // //       throw Exception(
// // // // //         'Authentication session not found. Please sign in again.',
// // // // //       );
// // // // //     }

// // // // //     final request = http.MultipartRequest(
// // // // //       'POST',
// // // // //       Uri.parse('$baseUrl/report'),
// // // // //     );

// // // // //     request.headers['Authorization'] = 'Bearer $token';
// // // // //     request.headers['Accept'] = 'application/json';

// // // // //     request.fields['address'] = address;
// // // // //     request.fields['latitude'] = latitude.toString();
// // // // //     request.fields['longitude'] = longitude.toString();
// // // // //     request.fields['building_type'] = buildingType;
// // // // //     request.fields['location_sensitivity'] = locationSensitivity;
// // // // //     request.fields['observed_condition'] = observedCondition;
// // // // //     request.fields['description'] = description.trim();

// // // // //     request.files.add(
// // // // //       await http.MultipartFile.fromPath(
// // // // //         'file',
// // // // //         imagePath,
// // // // //       ),
// // // // //     );

// // // // //     final streamedResponse =
// // // // //         await request.send().timeout(
// // // // //       const Duration(seconds: 60),
// // // // //     );

// // // // //     final response =
// // // // //         await http.Response.fromStream(
// // // // //       streamedResponse,
// // // // //     );

// // // // //     final data = _decodeResponse(response);

// // // // //     if (data is Map) {
// // // // //       return Map<String, dynamic>.from(data);
// // // // //     }

// // // // //     throw Exception(
// // // // //       'Invalid report response from server.',
// // // // //     );
// // // // //   }

// // // // //   // ==================================================
// // // // //   // USER
// // // // //   // GET MY REPORTS
// // // // //   // ==================================================

// // // // //   static Future<List<DamageReport>>
// // // // //       getMyReports() async {
// // // // //     final headers = await _authHeaders();

// // // // //     final response = await http
// // // // //         .get(
// // // // //           Uri.parse(
// // // // //             '$baseUrl/reports/me',
// // // // //           ),
// // // // //           headers: headers,
// // // // //         )
// // // // //         .timeout(
// // // // //           const Duration(
// // // // //             seconds: 30,
// // // // //           ),
// // // // //         );

// // // // //     final data = _decodeResponse(response);

// // // // //     if (data is List) {
// // // // //       return data
// // // // //           .map(
// // // // //             (item) => DamageReport.fromJson(
// // // // //               Map<String, dynamic>.from(
// // // // //                 item,
// // // // //               ),
// // // // //             ),
// // // // //           )
// // // // //           .toList();
// // // // //     }

// // // // //     throw Exception(
// // // // //       'Invalid reports response from server.',
// // // // //     );
// // // // //   }

// // // // //   // ==================================================
// // // // //   // USER
// // // // //   // GET ONE OF MY REPORTS
// // // // //   // ==================================================

// // // // //   static Future<Map<String, dynamic>>
// // // // //       getMyReport(
// // // // //     int reportId,
// // // // //   ) async {
// // // // //     final headers = await _authHeaders();

// // // // //     final response = await http
// // // // //         .get(
// // // // //           Uri.parse(
// // // // //             '$baseUrl/reports/me/$reportId',
// // // // //           ),
// // // // //           headers: headers,
// // // // //         )
// // // // //         .timeout(
// // // // //           const Duration(
// // // // //             seconds: 30,
// // // // //           ),
// // // // //         );

// // // // //     final data = _decodeResponse(response);

// // // // //     if (data is Map) {
// // // // //       return Map<String, dynamic>.from(
// // // // //         data,
// // // // //       );
// // // // //     }

// // // // //     throw Exception(
// // // // //       'Invalid report response from server.',
// // // // //     );
// // // // //   }

// // // // // // ==================================================
// // // // // // USER
// // // // // // REPORT SAME DAMAGE AGAIN
// // // // // // ==================================================

// // // // // static Future<Map<String, dynamic>>
// // // // //     reportAgain(
// // // // //   int reportId,
// // // // // ) async {
// // // // //   final headers =
// // // // //       await _authHeaders();

// // // // //   final response = await http
// // // // //       .post(
// // // // //         Uri.parse(
// // // // //           '$baseUrl/reports/me/$reportId/report-again',
// // // // //         ),
// // // // //         headers: headers,
// // // // //       )
// // // // //       .timeout(
// // // // //         const Duration(
// // // // //           seconds: 30,
// // // // //         ),
// // // // //       );

// // // // //   final data =
// // // // //       _decodeResponse(response);

// // // // //   if (data is Map) {
// // // // //     return Map<String, dynamic>.from(
// // // // //       data,
// // // // //     );
// // // // //   }

// // // // //   throw Exception(
// // // // //     'Invalid report-again response from server.',
// // // // //   );
// // // // // }
// // // // //   // ==================================================
// // // // //   // USER
// // // // //   // NOTIFICATIONS
// // // // //   // ==================================================

// // // // //   static Future<List<Map<String, dynamic>>> getNotifications() async {
// // // // //     final headers = await _authHeaders();

// // // // //     final response = await http
// // // // //         .get(
// // // // //           Uri.parse('$baseUrl/notifications'),
// // // // //           headers: headers,
// // // // //         )
// // // // //         .timeout(
// // // // //           const Duration(seconds: 30),
// // // // //         );

// // // // //     final data = _decodeResponse(response);

// // // // //     if (data is List) {
// // // // //       return data
// // // // //           .map(
// // // // //             (item) => Map<String, dynamic>.from(item as Map),
// // // // //           )
// // // // //           .toList();
// // // // //     }

// // // // //     throw Exception(
// // // // //       'Invalid notifications response from server.',
// // // // //     );
// // // // //   }

// // // // //   static Future<int> getUnreadNotificationCount() async {
// // // // //     final headers = await _authHeaders();

// // // // //     final response = await http
// // // // //         .get(
// // // // //           Uri.parse('$baseUrl/notifications/unread-count'),
// // // // //           headers: headers,
// // // // //         )
// // // // //         .timeout(
// // // // //           const Duration(seconds: 30),
// // // // //         );

// // // // //     final data = _decodeResponse(response);

// // // // //     if (data is Map && data['unread_count'] != null) {
// // // // //       return int.tryParse(
// // // // //             data['unread_count'].toString(),
// // // // //           ) ??
// // // // //           0;
// // // // //     }

// // // // //     throw Exception(
// // // // //       'Invalid unread notification count response from server.',
// // // // //     );
// // // // //   }

// // // // //   static Future<Map<String, dynamic>> markNotificationAsRead(
// // // // //     int notificationId,
// // // // //   ) async {
// // // // //     final headers = await _authHeaders();

// // // // //     final response = await http
// // // // //         .patch(
// // // // //           Uri.parse(
// // // // //             '$baseUrl/notifications/$notificationId/read',
// // // // //           ),
// // // // //           headers: headers,
// // // // //         )
// // // // //         .timeout(
// // // // //           const Duration(seconds: 30),
// // // // //         );

// // // // //     final data = _decodeResponse(response);

// // // // //     if (data is Map) {
// // // // //       return Map<String, dynamic>.from(data);
// // // // //     }

// // // // //     throw Exception(
// // // // //       'Invalid notification update response from server.',
// // // // //     );
// // // // //   }

// // // // //   static Future<Map<String, dynamic>> markAllNotificationsAsRead() async {
// // // // //     final headers = await _authHeaders();

// // // // //     final response = await http
// // // // //         .patch(
// // // // //           Uri.parse('$baseUrl/notifications/read-all'),
// // // // //           headers: headers,
// // // // //         )
// // // // //         .timeout(
// // // // //           const Duration(seconds: 30),
// // // // //         );

// // // // //     final data = _decodeResponse(response);

// // // // //     if (data is Map) {
// // // // //       return Map<String, dynamic>.from(data);
// // // // //     }

// // // // //     throw Exception(
// // // // //       'Invalid mark-all-notifications response from server.',
// // // // //     );
// // // // //   }

// // // // //   // ==================================================
// // // // //   // ADMIN
// // // // //   // GET ALL REPORTS
// // // // //   // ==================================================

// // // // //   static Future<List<DamageReport>>
// // // // //       getAdminReports() async {
// // // // //     final headers = await _authHeaders();

// // // // //     final response = await http
// // // // //         .get(
// // // // //           Uri.parse(
// // // // //             '$baseUrl/admin/reports',
// // // // //           ),
// // // // //           headers: headers,
// // // // //         )
// // // // //         .timeout(
// // // // //           const Duration(
// // // // //             seconds: 30,
// // // // //           ),
// // // // //         );

// // // // //     final data = _decodeResponse(response);

// // // // //     if (data is List) {
// // // // //       return data
// // // // //           .map(
// // // // //             (item) => DamageReport.fromJson(
// // // // //               Map<String, dynamic>.from(
// // // // //                 item,
// // // // //               ),
// // // // //             ),
// // // // //           )
// // // // //           .toList();
// // // // //     }

// // // // //     throw Exception(
// // // // //       'Invalid reports response from server.',
// // // // //     );
// // // // //   }

// // // // //   // ==================================================
// // // // //   // ADMIN
// // // // //   // GET SINGLE REPORT
// // // // //   // ==================================================

// // // // //   static Future<Map<String, dynamic>>
// // // // //       getAdminReport(
// // // // //     int reportId,
// // // // //   ) async {
// // // // //     final headers = await _authHeaders();

// // // // //     final response = await http
// // // // //         .get(
// // // // //           Uri.parse(
// // // // //             '$baseUrl/admin/reports/$reportId',
// // // // //           ),
// // // // //           headers: headers,
// // // // //         )
// // // // //         .timeout(
// // // // //           const Duration(
// // // // //             seconds: 30,
// // // // //           ),
// // // // //         );

// // // // //     final data = _decodeResponse(response);

// // // // //     if (data is Map) {
// // // // //       return Map<String, dynamic>.from(
// // // // //         data,
// // // // //       );
// // // // //     }

// // // // //     throw Exception(
// // // // //       'Invalid report response from server.',
// // // // //     );
// // // // //   }

// // // // //   // ==================================================
// // // // //   // ADMIN
// // // // //   // GET DASHBOARD SUMMARY
// // // // //   // ==================================================

// // // // //   static Future<Map<String, dynamic>>
// // // // //       getAdminSummary() async {
// // // // //     final headers = await _authHeaders();

// // // // //     final response = await http
// // // // //         .get(
// // // // //           Uri.parse(
// // // // //             '$baseUrl/admin/summary',
// // // // //           ),
// // // // //           headers: headers,
// // // // //         )
// // // // //         .timeout(
// // // // //           const Duration(
// // // // //             seconds: 30,
// // // // //           ),
// // // // //         );

// // // // //     final data = _decodeResponse(response);

// // // // //     if (data is Map) {
// // // // //       return Map<String, dynamic>.from(
// // // // //         data,
// // // // //       );
// // // // //     }

// // // // //     throw Exception(
// // // // //       'Invalid admin summary response from server.',
// // // // //     );
// // // // //   }

// // // // //   // ==================================================
// // // // //   // ADMIN
// // // // //   // UPDATE REPORT STATUS
// // // // //   // ==================================================

// // // // //   static Future<Map<String, dynamic>>
// // // // //       updateReportStatus(
// // // // //     int reportId,
// // // // //     String status,
// // // // //   ) async {
// // // // //     final headers = await _authHeaders();

// // // // //     final response = await http
// // // // //         .patch(
// // // // //           Uri.parse(
// // // // //             '$baseUrl/admin/reports/$reportId/status',
// // // // //           ),
// // // // //           headers: headers,
// // // // //           body: jsonEncode({
// // // // //             'status': status,
// // // // //           }),
// // // // //         )
// // // // //         .timeout(
// // // // //           const Duration(
// // // // //             seconds: 30,
// // // // //           ),
// // // // //         );

// // // // //     final data = _decodeResponse(response);

// // // // //     if (data is Map) {
// // // // //       return Map<String, dynamic>.from(
// // // // //         data,
// // // // //       );
// // // // //     }

// // // // //     throw Exception(
// // // // //       'Invalid status update response from server.',
// // // // //     );
// // // // //   }

// // // // //   // ==================================================
// // // // //   // EXISTING ADMIN SCREENS
// // // // //   // BACKWARD COMPATIBILITY
// // // // //   // ==================================================
// // // // //   //
// // // // //   // Your existing:
// // // // //   // - report_history_screen.dart
// // // // //   // - map_screen.dart
// // // // //   //
// // // // //   // currently call:
// // // // //   //
// // // // //   // ApiService.getReports()
// // // // //   //
// // // // //   // We keep this method so those screens continue
// // // // //   // working without modification.
// // // // //   //
// // // // //   // It now securely uses:
// // // // //   //
// // // // //   // GET /admin/reports
// // // // //   //
// // // // //   // instead of the old public GET /reports.
// // // // //   // ==================================================

// // // // //   static Future<List<DamageReport>>
// // // // //       getReports() async {
// // // // //     return getAdminReports();
// // // // //   }
// // // // // }


// // // // import 'dart:convert';

// // // // import 'package:http/http.dart' as http;

// // // // import '../models/report.dart';
// // // // import 'session_service.dart';

// // // // class ApiService {
// // // //   // ==================================================
// // // //   // BASE URL
// // // //   // ==================================================

// // // //   static const String baseUrl =
// // // //       'http://192.168.100.82:8000';

// // // //   // ==================================================
// // // //   // AUTH HEADERS
// // // //   // ==================================================

// // // //   static Future<Map<String, String>> _authHeaders() async {
// // // //     final token = await SessionService.getToken();

// // // //     if (token == null || token.trim().isEmpty) {
// // // //       throw Exception(
// // // //         'Authentication session not found. Please sign in again.',
// // // //       );
// // // //     }

// // // //     return {
// // // //       'Accept': 'application/json',
// // // //       'Content-Type': 'application/json',
// // // //       'Authorization': 'Bearer $token',
// // // //     };
// // // //   }

// // // //   // ==================================================
// // // //   // RESPONSE HANDLER
// // // //   // ==================================================

// // // //   static dynamic _decodeResponse(
// // // //     http.Response response,
// // // //   ) {
// // // //     dynamic data;

// // // //     try {
// // // //       if (response.body.trim().isNotEmpty) {
// // // //         data = jsonDecode(response.body);
// // // //       }
// // // //     } catch (_) {
// // // //       data = null;
// // // //     }

// // // //     // Successful response
// // // //     if (response.statusCode >= 200 &&
// // // //         response.statusCode < 300) {
// // // //       return data;
// // // //     }

// // // //     // Default error
// // // //     String message =
// // // //         'Request failed (${response.statusCode}).';

// // // //     // FastAPI normally returns:
// // // //     // {"detail": "..."}
// // // //     if (data is Map && data['detail'] != null) {
// // // //       message = data['detail'].toString();
// // // //     } else if (response.body.trim().isNotEmpty) {
// // // //       message = response.body;
// // // //     }

// // // //     throw Exception(message);
// // // //   }

// // // //   // ==================================================
// // // //   // DAMAGE IMAGE URL
// // // //   // ==================================================

// // // //   static String? getDamageImageUrl(
// // // //     String? imagePath,
// // // //   ) {
// // // //     if (imagePath == null ||
// // // //         imagePath.trim().isEmpty) {
// // // //       return null;
// // // //     }

// // // //     String normalized =
// // // //         imagePath.trim().replaceAll('\\', '/');

// // // //     if (normalized.startsWith('http://') ||
// // // //         normalized.startsWith('https://')) {
// // // //       return normalized;
// // // //     }

// // // //     final uploadsIndex =
// // // //         normalized.indexOf('uploads/');

// // // //     if (uploadsIndex >= 0) {
// // // //       normalized =
// // // //           normalized.substring(uploadsIndex);
// // // //     } else {
// // // //       normalized =
// // // //           'uploads/${normalized.split('/').last}';
// // // //     }

// // // //     return '$baseUrl/$normalized';
// // // //   }

// // // //   // ==================================================
// // // //   // USER
// // // //   // SUBMIT DAMAGE REPORT
// // // //   // ==================================================

// // // //   static Future<Map<String, dynamic>> submitReport({
// // // //     required String imagePath,
// // // //     required String address,
// // // //     required double latitude,
// // // //     required double longitude,
// // // //     required String buildingType,
// // // //     required String locationSensitivity,
// // // //     required String observedCondition,
// // // //     String description = '',
// // // //   }) async {
// // // //     final token = await SessionService.getToken();

// // // //     if (token == null || token.trim().isEmpty) {
// // // //       throw Exception(
// // // //         'Authentication session not found. Please sign in again.',
// // // //       );
// // // //     }

// // // //     final request = http.MultipartRequest(
// // // //       'POST',
// // // //       Uri.parse('$baseUrl/report'),
// // // //     );

// // // //     request.headers['Authorization'] = 'Bearer $token';
// // // //     request.headers['Accept'] = 'application/json';

// // // //     request.fields['address'] = address;
// // // //     request.fields['latitude'] = latitude.toString();
// // // //     request.fields['longitude'] = longitude.toString();
// // // //     request.fields['building_type'] = buildingType;
// // // //     request.fields['location_sensitivity'] = locationSensitivity;
// // // //     request.fields['observed_condition'] = observedCondition;
// // // //     request.fields['description'] = description.trim();

// // // //     request.files.add(
// // // //       await http.MultipartFile.fromPath(
// // // //         'file',
// // // //         imagePath,
// // // //       ),
// // // //     );

// // // //     final streamedResponse =
// // // //         await request.send().timeout(
// // // //       const Duration(seconds: 60),
// // // //     );

// // // //     final response =
// // // //         await http.Response.fromStream(
// // // //       streamedResponse,
// // // //     );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is Map) {
// // // //       return Map<String, dynamic>.from(data);
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid report response from server.',
// // // //     );
// // // //   }

// // // //   // ==================================================
// // // //   // USER
// // // //   // GET MY REPORTS
// // // //   // ==================================================

// // // //   static Future<List<DamageReport>>
// // // //       getMyReports() async {
// // // //     final headers = await _authHeaders();

// // // //     final response = await http
// // // //         .get(
// // // //           Uri.parse(
// // // //             '$baseUrl/reports/me',
// // // //           ),
// // // //           headers: headers,
// // // //         )
// // // //         .timeout(
// // // //           const Duration(
// // // //             seconds: 30,
// // // //           ),
// // // //         );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is List) {
// // // //       return data
// // // //           .map(
// // // //             (item) => DamageReport.fromJson(
// // // //               Map<String, dynamic>.from(
// // // //                 item,
// // // //               ),
// // // //             ),
// // // //           )
// // // //           .toList();
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid reports response from server.',
// // // //     );
// // // //   }

// // // //   // ==================================================
// // // //   // USER
// // // //   // GET ONE OF MY REPORTS
// // // //   // ==================================================

// // // //   static Future<Map<String, dynamic>>
// // // //       getMyReport(
// // // //     int reportId,
// // // //   ) async {
// // // //     final headers = await _authHeaders();

// // // //     final response = await http
// // // //         .get(
// // // //           Uri.parse(
// // // //             '$baseUrl/reports/me/$reportId',
// // // //           ),
// // // //           headers: headers,
// // // //         )
// // // //         .timeout(
// // // //           const Duration(
// // // //             seconds: 30,
// // // //           ),
// // // //         );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is Map) {
// // // //       return Map<String, dynamic>.from(
// // // //         data,
// // // //       );
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid report response from server.',
// // // //     );
// // // //   }

// // // // // ==================================================
// // // // // USER
// // // // // REPORT SAME DAMAGE AGAIN
// // // // // ==================================================

// // // // static Future<Map<String, dynamic>>
// // // //     reportAgain(
// // // //   int reportId,
// // // // ) async {
// // // //   final headers =
// // // //       await _authHeaders();

// // // //   final response = await http
// // // //       .post(
// // // //         Uri.parse(
// // // //           '$baseUrl/reports/me/$reportId/report-again',
// // // //         ),
// // // //         headers: headers,
// // // //       )
// // // //       .timeout(
// // // //         const Duration(
// // // //           seconds: 30,
// // // //         ),
// // // //       );

// // // //   final data =
// // // //       _decodeResponse(response);

// // // //   if (data is Map) {
// // // //     return Map<String, dynamic>.from(
// // // //       data,
// // // //     );
// // // //   }

// // // //   throw Exception(
// // // //     'Invalid report-again response from server.',
// // // //   );
// // // // }
// // // //   // ==================================================
// // // //   // USER
// // // //   // GET REPORT STATUS TIMELINE
// // // //   // ==================================================

// // // //   static Future<Map<String, dynamic>> getReportTimeline(
// // // //     int reportId,
// // // //   ) async {
// // // //     final headers = await _authHeaders();

// // // //     final response = await http
// // // //         .get(
// // // //           Uri.parse(
// // // //             '$baseUrl/reports/me/$reportId/timeline',
// // // //           ),
// // // //           headers: headers,
// // // //         )
// // // //         .timeout(
// // // //           const Duration(seconds: 30),
// // // //         );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is Map) {
// // // //       return Map<String, dynamic>.from(data);
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid report timeline response from server.',
// // // //     );
// // // //   }

// // // //   // ==================================================
// // // //   // ADMIN
// // // //   // GET ALL REPORTS
// // // //   // ==================================================

// // // //   static Future<List<DamageReport>>
// // // //       getAdminReports() async {
// // // //     final headers = await _authHeaders();

// // // //     final response = await http
// // // //         .get(
// // // //           Uri.parse(
// // // //             '$baseUrl/admin/reports',
// // // //           ),
// // // //           headers: headers,
// // // //         )
// // // //         .timeout(
// // // //           const Duration(
// // // //             seconds: 30,
// // // //           ),
// // // //         );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is List) {
// // // //       return data
// // // //           .map(
// // // //             (item) => DamageReport.fromJson(
// // // //               Map<String, dynamic>.from(
// // // //                 item,
// // // //               ),
// // // //             ),
// // // //           )
// // // //           .toList();
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid reports response from server.',
// // // //     );
// // // //   }

// // // //   // ==================================================
// // // //   // ADMIN
// // // //   // GET SINGLE REPORT
// // // //   // ==================================================

// // // //   static Future<Map<String, dynamic>>
// // // //       getAdminReport(
// // // //     int reportId,
// // // //   ) async {
// // // //     final headers = await _authHeaders();

// // // //     final response = await http
// // // //         .get(
// // // //           Uri.parse(
// // // //             '$baseUrl/admin/reports/$reportId',
// // // //           ),
// // // //           headers: headers,
// // // //         )
// // // //         .timeout(
// // // //           const Duration(
// // // //             seconds: 30,
// // // //           ),
// // // //         );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is Map) {
// // // //       return Map<String, dynamic>.from(
// // // //         data,
// // // //       );
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid report response from server.',
// // // //     );
// // // //   }

// // // //   // ==================================================
// // // //   // ADMIN
// // // //   // GET DASHBOARD SUMMARY
// // // //   // ==================================================

// // // //   static Future<Map<String, dynamic>>
// // // //       getAdminSummary() async {
// // // //     final headers = await _authHeaders();

// // // //     final response = await http
// // // //         .get(
// // // //           Uri.parse(
// // // //             '$baseUrl/admin/summary',
// // // //           ),
// // // //           headers: headers,
// // // //         )
// // // //         .timeout(
// // // //           const Duration(
// // // //             seconds: 30,
// // // //           ),
// // // //         );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is Map) {
// // // //       return Map<String, dynamic>.from(
// // // //         data,
// // // //       );
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid admin summary response from server.',
// // // //     );
// // // //   }

// // // //   // ==================================================
// // // //   // ADMIN
// // // //   // UPDATE REPORT STATUS
// // // //   // ==================================================

// // // //   static Future<Map<String, dynamic>>
// // // //       updateReportStatus(
// // // //     int reportId,
// // // //     String status,
// // // //   ) async {
// // // //     final headers = await _authHeaders();

// // // //     final response = await http
// // // //         .patch(
// // // //           Uri.parse(
// // // //             '$baseUrl/admin/reports/$reportId/status',
// // // //           ),
// // // //           headers: headers,
// // // //           body: jsonEncode({
// // // //             'status': status,
// // // //           }),
// // // //         )
// // // //         .timeout(
// // // //           const Duration(
// // // //             seconds: 30,
// // // //           ),
// // // //         );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is Map) {
// // // //       return Map<String, dynamic>.from(
// // // //         data,
// // // //       );
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid status update response from server.',
// // // //     );
// // // //   }

// // // //   // ==================================================
// // // //   // EXISTING ADMIN SCREENS
// // // //   // BACKWARD COMPATIBILITY
// // // //   // ==================================================
// // // //   //
// // // //   // Your existing:
// // // //   // - report_history_screen.dart
// // // //   // - map_screen.dart
// // // //   //
// // // //   // currently call:
// // // //   //
// // // //   // ApiService.getReports()
// // // //   //
// // // //   // We keep this method so those screens continue
// // // //   // working without modification.
// // // //   //
// // // //   // It now securely uses:
// // // //   //
// // // //   // GET /admin/reports
// // // //   //
// // // //   // instead of the old public GET /reports.
// // // //   // ==================================================

// // // //   static Future<List<DamageReport>>
// // // //       getReports() async {
// // // //     return getAdminReports();
// // // //   }
// // // // }



// // // // import 'dart:convert';

// // // // import 'package:http/http.dart' as http;

// // // // import '../models/report.dart';
// // // // import 'session_service.dart';

// // // // class ApiService {
// // // //   // ==================================================
// // // //   // BASE URL
// // // //   // ==================================================

// // // //   static const String baseUrl =
// // // //       'http://192.168.100.82:8000';

// // // //   // ==================================================
// // // //   // AUTH HEADERS
// // // //   // ==================================================

// // // //   static Future<Map<String, String>> _authHeaders() async {
// // // //     final token = await SessionService.getToken();

// // // //     if (token == null || token.trim().isEmpty) {
// // // //       throw Exception(
// // // //         'Authentication session not found. Please sign in again.',
// // // //       );
// // // //     }

// // // //     return {
// // // //       'Accept': 'application/json',
// // // //       'Content-Type': 'application/json',
// // // //       'Authorization': 'Bearer $token',
// // // //     };
// // // //   }

// // // //   // ==================================================
// // // //   // RESPONSE HANDLER
// // // //   // ==================================================

// // // //   static dynamic _decodeResponse(
// // // //     http.Response response,
// // // //   ) {
// // // //     dynamic data;

// // // //     try {
// // // //       if (response.body.trim().isNotEmpty) {
// // // //         data = jsonDecode(response.body);
// // // //       }
// // // //     } catch (_) {
// // // //       data = null;
// // // //     }

// // // //     // Successful response
// // // //     if (response.statusCode >= 200 &&
// // // //         response.statusCode < 300) {
// // // //       return data;
// // // //     }

// // // //     // Default error
// // // //     String message =
// // // //         'Request failed (${response.statusCode}).';

// // // //     // FastAPI normally returns:
// // // //     // {"detail": "..."}
// // // //     if (data is Map && data['detail'] != null) {
// // // //       message = data['detail'].toString();
// // // //     } else if (response.body.trim().isNotEmpty) {
// // // //       message = response.body;
// // // //     }

// // // //     throw Exception(message);
// // // //   }

// // // //   // ==================================================
// // // //   // DAMAGE IMAGE URL
// // // //   // ==================================================

// // // //   static String? getDamageImageUrl(
// // // //     String? imagePath,
// // // //   ) {
// // // //     if (imagePath == null ||
// // // //         imagePath.trim().isEmpty) {
// // // //       return null;
// // // //     }

// // // //     String normalized =
// // // //         imagePath.trim().replaceAll('\\', '/');

// // // //     if (normalized.startsWith('http://') ||
// // // //         normalized.startsWith('https://')) {
// // // //       return normalized;
// // // //     }

// // // //     final uploadsIndex =
// // // //         normalized.indexOf('uploads/');

// // // //     if (uploadsIndex >= 0) {
// // // //       normalized =
// // // //           normalized.substring(uploadsIndex);
// // // //     } else {
// // // //       normalized =
// // // //           'uploads/${normalized.split('/').last}';
// // // //     }

// // // //     return '$baseUrl/$normalized';
// // // //   }

// // // //   // ==================================================
// // // //   // USER
// // // //   // SUBMIT DAMAGE REPORT
// // // //   // ==================================================

// // // //   static Future<Map<String, dynamic>> submitReport({
// // // //     required String imagePath,
// // // //     required String address,
// // // //     required double latitude,
// // // //     required double longitude,
// // // //     required String buildingType,
// // // //     required String locationSensitivity,
// // // //     required String observedCondition,
// // // //     String description = '',
// // // //   }) async {
// // // //     final token = await SessionService.getToken();

// // // //     if (token == null || token.trim().isEmpty) {
// // // //       throw Exception(
// // // //         'Authentication session not found. Please sign in again.',
// // // //       );
// // // //     }

// // // //     final request = http.MultipartRequest(
// // // //       'POST',
// // // //       Uri.parse('$baseUrl/report'),
// // // //     );

// // // //     request.headers['Authorization'] = 'Bearer $token';
// // // //     request.headers['Accept'] = 'application/json';

// // // //     request.fields['address'] = address;
// // // //     request.fields['latitude'] = latitude.toString();
// // // //     request.fields['longitude'] = longitude.toString();
// // // //     request.fields['building_type'] = buildingType;
// // // //     request.fields['location_sensitivity'] = locationSensitivity;
// // // //     request.fields['observed_condition'] = observedCondition;
// // // //     request.fields['description'] = description.trim();

// // // //     request.files.add(
// // // //       await http.MultipartFile.fromPath(
// // // //         'file',
// // // //         imagePath,
// // // //       ),
// // // //     );

// // // //     final streamedResponse =
// // // //         await request.send().timeout(
// // // //       const Duration(seconds: 60),
// // // //     );

// // // //     final response =
// // // //         await http.Response.fromStream(
// // // //       streamedResponse,
// // // //     );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is Map) {
// // // //       return Map<String, dynamic>.from(data);
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid report response from server.',
// // // //     );
// // // //   }

// // // //   // ==================================================
// // // //   // USER
// // // //   // GET MY REPORTS
// // // //   // ==================================================

// // // //   static Future<List<DamageReport>>
// // // //       getMyReports() async {
// // // //     final headers = await _authHeaders();

// // // //     final response = await http
// // // //         .get(
// // // //           Uri.parse(
// // // //             '$baseUrl/reports/me',
// // // //           ),
// // // //           headers: headers,
// // // //         )
// // // //         .timeout(
// // // //           const Duration(
// // // //             seconds: 30,
// // // //           ),
// // // //         );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is List) {
// // // //       return data
// // // //           .map(
// // // //             (item) => DamageReport.fromJson(
// // // //               Map<String, dynamic>.from(
// // // //                 item,
// // // //               ),
// // // //             ),
// // // //           )
// // // //           .toList();
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid reports response from server.',
// // // //     );
// // // //   }

// // // //   // ==================================================
// // // //   // USER
// // // //   // GET ONE OF MY REPORTS
// // // //   // ==================================================

// // // //   static Future<Map<String, dynamic>>
// // // //       getMyReport(
// // // //     int reportId,
// // // //   ) async {
// // // //     final headers = await _authHeaders();

// // // //     final response = await http
// // // //         .get(
// // // //           Uri.parse(
// // // //             '$baseUrl/reports/me/$reportId',
// // // //           ),
// // // //           headers: headers,
// // // //         )
// // // //         .timeout(
// // // //           const Duration(
// // // //             seconds: 30,
// // // //           ),
// // // //         );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is Map) {
// // // //       return Map<String, dynamic>.from(
// // // //         data,
// // // //       );
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid report response from server.',
// // // //     );
// // // //   }

// // // // // ==================================================
// // // // // USER
// // // // // REPORT SAME DAMAGE AGAIN
// // // // // ==================================================

// // // // static Future<Map<String, dynamic>>
// // // //     reportAgain(
// // // //   int reportId,
// // // // ) async {
// // // //   final headers =
// // // //       await _authHeaders();

// // // //   final response = await http
// // // //       .post(
// // // //         Uri.parse(
// // // //           '$baseUrl/reports/me/$reportId/report-again',
// // // //         ),
// // // //         headers: headers,
// // // //       )
// // // //       .timeout(
// // // //         const Duration(
// // // //           seconds: 30,
// // // //         ),
// // // //       );

// // // //   final data =
// // // //       _decodeResponse(response);

// // // //   if (data is Map) {
// // // //     return Map<String, dynamic>.from(
// // // //       data,
// // // //     );
// // // //   }

// // // //   throw Exception(
// // // //     'Invalid report-again response from server.',
// // // //   );
// // // // }
// // // //   // ==================================================
// // // //   // ADMIN
// // // //   // GET ALL REPORTS
// // // //   // ==================================================

// // // //   static Future<List<DamageReport>>
// // // //       getAdminReports() async {
// // // //     final headers = await _authHeaders();

// // // //     final response = await http
// // // //         .get(
// // // //           Uri.parse(
// // // //             '$baseUrl/admin/reports',
// // // //           ),
// // // //           headers: headers,
// // // //         )
// // // //         .timeout(
// // // //           const Duration(
// // // //             seconds: 30,
// // // //           ),
// // // //         );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is List) {
// // // //       return data
// // // //           .map(
// // // //             (item) => DamageReport.fromJson(
// // // //               Map<String, dynamic>.from(
// // // //                 item,
// // // //               ),
// // // //             ),
// // // //           )
// // // //           .toList();
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid reports response from server.',
// // // //     );
// // // //   }

// // // //   // ==================================================
// // // //   // ADMIN
// // // //   // GET SINGLE REPORT
// // // //   // ==================================================

// // // //   static Future<Map<String, dynamic>>
// // // //       getAdminReport(
// // // //     int reportId,
// // // //   ) async {
// // // //     final headers = await _authHeaders();

// // // //     final response = await http
// // // //         .get(
// // // //           Uri.parse(
// // // //             '$baseUrl/admin/reports/$reportId',
// // // //           ),
// // // //           headers: headers,
// // // //         )
// // // //         .timeout(
// // // //           const Duration(
// // // //             seconds: 30,
// // // //           ),
// // // //         );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is Map) {
// // // //       return Map<String, dynamic>.from(
// // // //         data,
// // // //       );
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid report response from server.',
// // // //     );
// // // //   }

// // // //   // ==================================================
// // // //   // ADMIN
// // // //   // GET DASHBOARD SUMMARY
// // // //   // ==================================================

// // // //   static Future<Map<String, dynamic>>
// // // //       getAdminSummary() async {
// // // //     final headers = await _authHeaders();

// // // //     final response = await http
// // // //         .get(
// // // //           Uri.parse(
// // // //             '$baseUrl/admin/summary',
// // // //           ),
// // // //           headers: headers,
// // // //         )
// // // //         .timeout(
// // // //           const Duration(
// // // //             seconds: 30,
// // // //           ),
// // // //         );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is Map) {
// // // //       return Map<String, dynamic>.from(
// // // //         data,
// // // //       );
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid admin summary response from server.',
// // // //     );
// // // //   }

// // // //   // ==================================================
// // // //   // ADMIN
// // // //   // UPDATE REPORT STATUS
// // // //   // ==================================================

// // // //   static Future<Map<String, dynamic>>
// // // //       updateReportStatus(
// // // //     int reportId,
// // // //     String status,
// // // //   ) async {
// // // //     final headers = await _authHeaders();

// // // //     final response = await http
// // // //         .patch(
// // // //           Uri.parse(
// // // //             '$baseUrl/admin/reports/$reportId/status',
// // // //           ),
// // // //           headers: headers,
// // // //           body: jsonEncode({
// // // //             'status': status,
// // // //           }),
// // // //         )
// // // //         .timeout(
// // // //           const Duration(
// // // //             seconds: 30,
// // // //           ),
// // // //         );

// // // //     final data = _decodeResponse(response);

// // // //     if (data is Map) {
// // // //       return Map<String, dynamic>.from(
// // // //         data,
// // // //       );
// // // //     }

// // // //     throw Exception(
// // // //       'Invalid status update response from server.',
// // // //     );
// // // //   }

// // // //   // ==================================================
// // // //   // EXISTING ADMIN SCREENS
// // // //   // BACKWARD COMPATIBILITY
// // // //   // ==================================================
// // // //   //
// // // //   // Your existing:
// // // //   // - report_history_screen.dart
// // // //   // - map_screen.dart
// // // //   //
// // // //   // currently call:
// // // //   //
// // // //   // ApiService.getReports()
// // // //   //
// // // //   // We keep this method so those screens continue
// // // //   // working without modification.
// // // //   //
// // // //   // It now securely uses:
// // // //   //
// // // //   // GET /admin/reports
// // // //   //
// // // //   // instead of the old public GET /reports.
// // // //   // ==================================================

// // // //   static Future<List<DamageReport>>
// // // //       getReports() async {
// // // //     return getAdminReports();
// // // //   }
// // // // }


// // // import 'dart:convert';

// // // import 'package:http/http.dart' as http;

// // // import '../models/report.dart';
// // // import 'session_service.dart';

// // // class ApiService {
// // //   // ==================================================
// // //   // BASE URL
// // //   // ==================================================

// // //   static const String baseUrl =
// // //       'http://192.168.100.82:8000';

// // //   // ==================================================
// // //   // AUTH HEADERS
// // //   // ==================================================

// // //   static Future<Map<String, String>> _authHeaders() async {
// // //     final token = await SessionService.getToken();

// // //     if (token == null || token.trim().isEmpty) {
// // //       throw Exception(
// // //         'Authentication session not found. Please sign in again.',
// // //       );
// // //     }

// // //     return {
// // //       'Accept': 'application/json',
// // //       'Content-Type': 'application/json',
// // //       'Authorization': 'Bearer $token',
// // //     };
// // //   }

// // //   // ==================================================
// // //   // RESPONSE HANDLER
// // //   // ==================================================

// // //   static dynamic _decodeResponse(
// // //     http.Response response,
// // //   ) {
// // //     dynamic data;

// // //     try {
// // //       if (response.body.trim().isNotEmpty) {
// // //         data = jsonDecode(response.body);
// // //       }
// // //     } catch (_) {
// // //       data = null;
// // //     }

// // //     // Successful response
// // //     if (response.statusCode >= 200 &&
// // //         response.statusCode < 300) {
// // //       return data;
// // //     }

// // //     // Default error
// // //     String message =
// // //         'Request failed (${response.statusCode}).';

// // //     // FastAPI normally returns:
// // //     // {"detail": "..."}
// // //     if (data is Map && data['detail'] != null) {
// // //       message = data['detail'].toString();
// // //     } else if (response.body.trim().isNotEmpty) {
// // //       message = response.body;
// // //     }

// // //     throw Exception(message);
// // //   }

// // //   // ==================================================
// // //   // DAMAGE IMAGE URL
// // //   // ==================================================

// // //   static String? getDamageImageUrl(
// // //     String? imagePath,
// // //   ) {
// // //     if (imagePath == null ||
// // //         imagePath.trim().isEmpty) {
// // //       return null;
// // //     }

// // //     String normalized =
// // //         imagePath.trim().replaceAll('\\', '/');

// // //     if (normalized.startsWith('http://') ||
// // //         normalized.startsWith('https://')) {
// // //       return normalized;
// // //     }

// // //     final uploadsIndex =
// // //         normalized.indexOf('uploads/');

// // //     if (uploadsIndex >= 0) {
// // //       normalized =
// // //           normalized.substring(uploadsIndex);
// // //     } else {
// // //       normalized =
// // //           'uploads/${normalized.split('/').last}';
// // //     }

// // //     return '$baseUrl/$normalized';
// // //   }

// // //   // ==================================================
// // //   // USER
// // //   // SUBMIT DAMAGE REPORT
// // //   // ==================================================

// // //   static Future<Map<String, dynamic>> submitReport({
// // //     required String imagePath,
// // //     required String address,
// // //     required double latitude,
// // //     required double longitude,
// // //     required String buildingType,
// // //     required String locationSensitivity,
// // //     required String observedCondition,
// // //     String description = '',
// // //   }) async {
// // //     final token = await SessionService.getToken();

// // //     if (token == null || token.trim().isEmpty) {
// // //       throw Exception(
// // //         'Authentication session not found. Please sign in again.',
// // //       );
// // //     }

// // //     final request = http.MultipartRequest(
// // //       'POST',
// // //       Uri.parse('$baseUrl/report'),
// // //     );

// // //     request.headers['Authorization'] = 'Bearer $token';
// // //     request.headers['Accept'] = 'application/json';

// // //     request.fields['address'] = address;
// // //     request.fields['latitude'] = latitude.toString();
// // //     request.fields['longitude'] = longitude.toString();
// // //     request.fields['building_type'] = buildingType;
// // //     request.fields['location_sensitivity'] = locationSensitivity;
// // //     request.fields['observed_condition'] = observedCondition;
// // //     request.fields['description'] = description.trim();

// // //     request.files.add(
// // //       await http.MultipartFile.fromPath(
// // //         'file',
// // //         imagePath,
// // //       ),
// // //     );

// // //     final streamedResponse =
// // //         await request.send().timeout(
// // //       const Duration(seconds: 60),
// // //     );

// // //     final response =
// // //         await http.Response.fromStream(
// // //       streamedResponse,
// // //     );

// // //     final data = _decodeResponse(response);

// // //     if (data is Map) {
// // //       return Map<String, dynamic>.from(data);
// // //     }

// // //     throw Exception(
// // //       'Invalid report response from server.',
// // //     );
// // //   }

// // //   // ==================================================
// // //   // USER
// // //   // GET MY REPORTS
// // //   // ==================================================

// // //   static Future<List<DamageReport>>
// // //       getMyReports() async {
// // //     final headers = await _authHeaders();

// // //     final response = await http
// // //         .get(
// // //           Uri.parse(
// // //             '$baseUrl/reports/me',
// // //           ),
// // //           headers: headers,
// // //         )
// // //         .timeout(
// // //           const Duration(
// // //             seconds: 30,
// // //           ),
// // //         );

// // //     final data = _decodeResponse(response);

// // //     if (data is List) {
// // //       return data
// // //           .map(
// // //             (item) => DamageReport.fromJson(
// // //               Map<String, dynamic>.from(
// // //                 item,
// // //               ),
// // //             ),
// // //           )
// // //           .toList();
// // //     }

// // //     throw Exception(
// // //       'Invalid reports response from server.',
// // //     );
// // //   }

// // //   // ==================================================
// // //   // USER
// // //   // GET ONE OF MY REPORTS
// // //   // ==================================================

// // //   static Future<Map<String, dynamic>>
// // //       getMyReport(
// // //     int reportId,
// // //   ) async {
// // //     final headers = await _authHeaders();

// // //     final response = await http
// // //         .get(
// // //           Uri.parse(
// // //             '$baseUrl/reports/me/$reportId',
// // //           ),
// // //           headers: headers,
// // //         )
// // //         .timeout(
// // //           const Duration(
// // //             seconds: 30,
// // //           ),
// // //         );

// // //     final data = _decodeResponse(response);

// // //     if (data is Map) {
// // //       return Map<String, dynamic>.from(
// // //         data,
// // //       );
// // //     }

// // //     throw Exception(
// // //       'Invalid report response from server.',
// // //     );
// // //   }

// // // // ==================================================
// // // // USER
// // // // REPORT SAME DAMAGE AGAIN
// // // // ==================================================

// // // static Future<Map<String, dynamic>>
// // //     reportAgain(
// // //   int reportId,
// // // ) async {
// // //   final headers =
// // //       await _authHeaders();

// // //   final response = await http
// // //       .post(
// // //         Uri.parse(
// // //           '$baseUrl/reports/me/$reportId/report-again',
// // //         ),
// // //         headers: headers,
// // //       )
// // //       .timeout(
// // //         const Duration(
// // //           seconds: 30,
// // //         ),
// // //       );

// // //   final data =
// // //       _decodeResponse(response);

// // //   if (data is Map) {
// // //     return Map<String, dynamic>.from(
// // //       data,
// // //     );
// // //   }

// // //   throw Exception(
// // //     'Invalid report-again response from server.',
// // //   );
// // // }
// // //   // ==================================================
// // //   // USER
// // //   // GET REPORT STATUS TIMELINE
// // //   // ==================================================

// // //   static Future<Map<String, dynamic>> getReportTimeline(
// // //     int reportId,
// // //   ) async {
// // //     final headers = await _authHeaders();

// // //     final response = await http
// // //         .get(
// // //           Uri.parse(
// // //             '$baseUrl/reports/me/$reportId/timeline',
// // //           ),
// // //           headers: headers,
// // //         )
// // //         .timeout(
// // //           const Duration(seconds: 30),
// // //         );

// // //     final data = _decodeResponse(response);

// // //     if (data is Map) {
// // //       return Map<String, dynamic>.from(data);
// // //     }

// // //     throw Exception(
// // //       'Invalid report timeline response from server.',
// // //     );
// // //   }

// // //   // ==================================================
// // //   // ADMIN
// // //   // GET ALL REPORTS
// // //   // ==================================================

// // //   static Future<List<DamageReport>>
// // //       getAdminReports() async {
// // //     final headers = await _authHeaders();

// // //     final response = await http
// // //         .get(
// // //           Uri.parse(
// // //             '$baseUrl/admin/reports',
// // //           ),
// // //           headers: headers,
// // //         )
// // //         .timeout(
// // //           const Duration(
// // //             seconds: 30,
// // //           ),
// // //         );

// // //     final data = _decodeResponse(response);

// // //     if (data is List) {
// // //       return data
// // //           .map(
// // //             (item) => DamageReport.fromJson(
// // //               Map<String, dynamic>.from(
// // //                 item,
// // //               ),
// // //             ),
// // //           )
// // //           .toList();
// // //     }

// // //     throw Exception(
// // //       'Invalid reports response from server.',
// // //     );
// // //   }

// // //   // ==================================================
// // //   // ADMIN
// // //   // GET SINGLE REPORT
// // //   // ==================================================

// // //   static Future<Map<String, dynamic>>
// // //       getAdminReport(
// // //     int reportId,
// // //   ) async {
// // //     final headers = await _authHeaders();

// // //     final response = await http
// // //         .get(
// // //           Uri.parse(
// // //             '$baseUrl/admin/reports/$reportId',
// // //           ),
// // //           headers: headers,
// // //         )
// // //         .timeout(
// // //           const Duration(
// // //             seconds: 30,
// // //           ),
// // //         );

// // //     final data = _decodeResponse(response);

// // //     if (data is Map) {
// // //       return Map<String, dynamic>.from(
// // //         data,
// // //       );
// // //     }

// // //     throw Exception(
// // //       'Invalid report response from server.',
// // //     );
// // //   }

// // //   // ==================================================
// // //   // ADMIN
// // //   // GET DASHBOARD SUMMARY
// // //   // ==================================================

// // //   static Future<Map<String, dynamic>>
// // //       getAdminSummary() async {
// // //     final headers = await _authHeaders();

// // //     final response = await http
// // //         .get(
// // //           Uri.parse(
// // //             '$baseUrl/admin/summary',
// // //           ),
// // //           headers: headers,
// // //         )
// // //         .timeout(
// // //           const Duration(
// // //             seconds: 30,
// // //           ),
// // //         );

// // //     final data = _decodeResponse(response);

// // //     if (data is Map) {
// // //       return Map<String, dynamic>.from(
// // //         data,
// // //       );
// // //     }

// // //     throw Exception(
// // //       'Invalid admin summary response from server.',
// // //     );
// // //   }

// // //   // ==================================================
// // //   // ADMIN
// // //   // UPDATE REPORT STATUS
// // //   // ==================================================

// // //   static Future<Map<String, dynamic>>
// // //       updateReportStatus(
// // //     int reportId,
// // //     String status,
// // //   ) async {
// // //     final headers = await _authHeaders();

// // //     final response = await http
// // //         .patch(
// // //           Uri.parse(
// // //             '$baseUrl/admin/reports/$reportId/status',
// // //           ),
// // //           headers: headers,
// // //           body: jsonEncode({
// // //             'status': status,
// // //           }),
// // //         )
// // //         .timeout(
// // //           const Duration(
// // //             seconds: 30,
// // //           ),
// // //         );

// // //     final data = _decodeResponse(response);

// // //     if (data is Map) {
// // //       return Map<String, dynamic>.from(
// // //         data,
// // //       );
// // //     }

// // //     throw Exception(
// // //       'Invalid status update response from server.',
// // //     );
// // //   }

// // //   // ==================================================
// // //   // EXISTING ADMIN SCREENS
// // //   // BACKWARD COMPATIBILITY
// // //   // ==================================================
// // //   //
// // //   // Your existing:
// // //   // - report_history_screen.dart
// // //   // - map_screen.dart
// // //   //
// // //   // currently call:
// // //   //
// // //   // ApiService.getReports()
// // //   //
// // //   // We keep this method so those screens continue
// // //   // working without modification.
// // //   //
// // //   // It now securely uses:
// // //   //
// // //   // GET /admin/reports
// // //   //
// // //   // instead of the old public GET /reports.
// // //   // ==================================================

// // //   static Future<List<DamageReport>>
// // //       getReports() async {
// // //     return getAdminReports();
// // //   }

// // //   // ==================================================
// // //   // USER
// // //   // NOTIFICATIONS
// // //   // ==================================================

// // //   static Future<List<Map<String, dynamic>>> getNotifications() async {
// // //     final headers = await _authHeaders();

// // //     final response = await http
// // //         .get(
// // //           Uri.parse('$baseUrl/notifications'),
// // //           headers: headers,
// // //         )
// // //         .timeout(
// // //           const Duration(seconds: 30),
// // //         );

// // //     final data = _decodeResponse(response);

// // //     if (data is List) {
// // //       return data
// // //           .map(
// // //             (item) => Map<String, dynamic>.from(item as Map),
// // //           )
// // //           .toList();
// // //     }

// // //     throw Exception(
// // //       'Invalid notifications response from server.',
// // //     );
// // //   }

// // //   static Future<int> getUnreadNotificationCount() async {
// // //     final headers = await _authHeaders();

// // //     final response = await http
// // //         .get(
// // //           Uri.parse('$baseUrl/notifications/unread-count'),
// // //           headers: headers,
// // //         )
// // //         .timeout(
// // //           const Duration(seconds: 30),
// // //         );

// // //     final data = _decodeResponse(response);

// // //     if (data is Map) {
// // //       final value = data['unread_count'];

// // //       if (value is int) {
// // //         return value;
// // //       }

// // //       if (value is num) {
// // //         return value.toInt();
// // //       }

// // //       return int.tryParse(value?.toString() ?? '') ?? 0;
// // //     }

// // //     throw Exception(
// // //       'Invalid unread notification count response from server.',
// // //     );
// // //   }

// // //   static Future<Map<String, dynamic>> markNotificationAsRead(
// // //     int notificationId,
// // //   ) async {
// // //     final headers = await _authHeaders();

// // //     final response = await http
// // //         .patch(
// // //           Uri.parse(
// // //             '$baseUrl/notifications/$notificationId/read',
// // //           ),
// // //           headers: headers,
// // //         )
// // //         .timeout(
// // //           const Duration(seconds: 30),
// // //         );

// // //     final data = _decodeResponse(response);

// // //     if (data is Map) {
// // //       return Map<String, dynamic>.from(data);
// // //     }

// // //     throw Exception(
// // //       'Invalid mark-notification-read response from server.',
// // //     );
// // //   }

// // //   static Future<Map<String, dynamic>> markAllNotificationsAsRead() async {
// // //     final headers = await _authHeaders();

// // //     final response = await http
// // //         .patch(
// // //           Uri.parse('$baseUrl/notifications/read-all'),
// // //           headers: headers,
// // //         )
// // //         .timeout(
// // //           const Duration(seconds: 30),
// // //         );

// // //     final data = _decodeResponse(response);

// // //     if (data is Map) {
// // //       return Map<String, dynamic>.from(data);
// // //     }

// // //     throw Exception(
// // //       'Invalid mark-all-notifications-read response from server.',
// // //     );
// // //   }

// // // }


// // import 'dart:convert';

// // import 'package:http/http.dart' as http;

// // import '../models/report.dart';
// // import 'session_service.dart';

// // class ApiService {
// //   // ==================================================
// //   // BASE URL
// //   // ==================================================

// //   static const String baseUrl =
// //       'http://10.30.177.108:8000';

// //   // ==================================================
// //   // AUTH HEADERS
// //   // ==================================================

// //   static Future<Map<String, String>> _authHeaders() async {
// //     final token = await SessionService.getToken();

// //     if (token == null || token.trim().isEmpty) {
// //       throw Exception(
// //         'Authentication session not found. Please sign in again.',
// //       );
// //     }

// //     return {
// //       'Accept': 'application/json',
// //       'Content-Type': 'application/json',
// //       'Authorization': 'Bearer $token',
// //     };
// //   }

// //   // ==================================================
// //   // RESPONSE HANDLER
// //   // ==================================================

// //   static dynamic _decodeResponse(
// //     http.Response response,
// //   ) {
// //     dynamic data;

// //     try {
// //       if (response.body.trim().isNotEmpty) {
// //         data = jsonDecode(response.body);
// //       }
// //     } catch (_) {
// //       data = null;
// //     }

// //     // Successful response
// //     if (response.statusCode >= 200 &&
// //         response.statusCode < 300) {
// //       return data;
// //     }

// //     // Default error
// //     String message =
// //         'Request failed (${response.statusCode}).';

// //     // FastAPI normally returns:
// //     // {"detail": "..."}
// //     if (data is Map && data['detail'] != null) {
// //       message = data['detail'].toString();
// //     } else if (response.body.trim().isNotEmpty) {
// //       message = response.body;
// //     }

// //     throw Exception(message);
// //   }

// //   // ==================================================
// //   // DAMAGE IMAGE URL
// //   // ==================================================

// //   static String? getDamageImageUrl(
// //     String? imagePath,
// //   ) {
// //     if (imagePath == null ||
// //         imagePath.trim().isEmpty) {
// //       return null;
// //     }

// //     String normalized =
// //         imagePath.trim().replaceAll('\\', '/');

// //     if (normalized.startsWith('http://') ||
// //         normalized.startsWith('https://')) {
// //       return normalized;
// //     }

// //     final uploadsIndex =
// //         normalized.indexOf('uploads/');

// //     if (uploadsIndex >= 0) {
// //       normalized =
// //           normalized.substring(uploadsIndex);
// //     } else {
// //       normalized =
// //           'uploads/${normalized.split('/').last}';
// //     }

// //     return '$baseUrl/$normalized';
// //   }

// //   // ==================================================
// //   // USER
// //   // SUBMIT DAMAGE REPORT
// //   // ==================================================

// //   static Future<Map<String, dynamic>> submitReport({
// //     required String imagePath,
// //     required String address,
// //     required double latitude,
// //     required double longitude,
// //     required String buildingType,
// //     required String locationSensitivity,
// //     required String observedCondition,
// //     String description = '',
// //   }) async {
// //     final token = await SessionService.getToken();

// //     if (token == null || token.trim().isEmpty) {
// //       throw Exception(
// //         'Authentication session not found. Please sign in again.',
// //       );
// //     }

// //     final request = http.MultipartRequest(
// //       'POST',
// //       Uri.parse('$baseUrl/report'),
// //     );

// //     request.headers['Authorization'] = 'Bearer $token';
// //     request.headers['Accept'] = 'application/json';

// //     request.fields['address'] = address;
// //     request.fields['latitude'] = latitude.toString();
// //     request.fields['longitude'] = longitude.toString();
// //     request.fields['building_type'] = buildingType;
// //     request.fields['location_sensitivity'] = locationSensitivity;
// //     request.fields['observed_condition'] = observedCondition;
// //     request.fields['description'] = description.trim();

// //     request.files.add(
// //       await http.MultipartFile.fromPath(
// //         'file',
// //         imagePath,
// //       ),
// //     );

// //     final streamedResponse =
// //         await request.send().timeout(
// //       const Duration(seconds: 60),
// //     );

// //     final response =
// //         await http.Response.fromStream(
// //       streamedResponse,
// //     );

// //     final data = _decodeResponse(response);

// //     if (data is Map) {
// //       return Map<String, dynamic>.from(data);
// //     }

// //     throw Exception(
// //       'Invalid report response from server.',
// //     );
// //   }

// //   // ==================================================
// //   // USER
// //   // GET MY REPORTS
// //   // ==================================================

// //   static Future<List<DamageReport>>
// //       getMyReports() async {
// //     final headers = await _authHeaders();

// //     final response = await http
// //         .get(
// //           Uri.parse(
// //             '$baseUrl/reports/me',
// //           ),
// //           headers: headers,
// //         )
// //         .timeout(
// //           const Duration(
// //             seconds: 30,
// //           ),
// //         );

// //     final data = _decodeResponse(response);

// //     if (data is List) {
// //       return data
// //           .map(
// //             (item) => DamageReport.fromJson(
// //               Map<String, dynamic>.from(
// //                 item,
// //               ),
// //             ),
// //           )
// //           .toList();
// //     }

// //     throw Exception(
// //       'Invalid reports response from server.',
// //     );
// //   }

// //   // ==================================================
// //   // USER
// //   // GET ONE OF MY REPORTS
// //   // ==================================================

// //   static Future<Map<String, dynamic>>
// //       getMyReport(
// //     int reportId,
// //   ) async {
// //     final headers = await _authHeaders();

// //     final response = await http
// //         .get(
// //           Uri.parse(
// //             '$baseUrl/reports/me/$reportId',
// //           ),
// //           headers: headers,
// //         )
// //         .timeout(
// //           const Duration(
// //             seconds: 30,
// //           ),
// //         );

// //     final data = _decodeResponse(response);

// //     if (data is Map) {
// //       return Map<String, dynamic>.from(
// //         data,
// //       );
// //     }

// //     throw Exception(
// //       'Invalid report response from server.',
// //     );
// //   }

// // // ==================================================
// // // USER
// // // REPORT SAME DAMAGE AGAIN
// // // ==================================================

// // static Future<Map<String, dynamic>>
// //     reportAgain(
// //   int reportId,
// // ) async {
// //   final headers =
// //       await _authHeaders();

// //   final response = await http
// //       .post(
// //         Uri.parse(
// //           '$baseUrl/reports/me/$reportId/report-again',
// //         ),
// //         headers: headers,
// //       )
// //       .timeout(
// //         const Duration(
// //           seconds: 30,
// //         ),
// //       );

// //   final data =
// //       _decodeResponse(response);

// //   if (data is Map) {
// //     return Map<String, dynamic>.from(
// //       data,
// //     );
// //   }

// //   throw Exception(
// //     'Invalid report-again response from server.',
// //   );
// // }
// //   // ==================================================
// //   // USER
// //   // GET REPORT STATUS TIMELINE
// //   // ==================================================

// //   static Future<Map<String, dynamic>> getReportTimeline(
// //     int reportId,
// //   ) async {
// //     final headers = await _authHeaders();

// //     final response = await http
// //         .get(
// //           Uri.parse(
// //             '$baseUrl/reports/me/$reportId/timeline',
// //           ),
// //           headers: headers,
// //         )
// //         .timeout(
// //           const Duration(seconds: 30),
// //         );

// //     final data = _decodeResponse(response);

// //     if (data is Map) {
// //       return Map<String, dynamic>.from(data);
// //     }

// //     throw Exception(
// //       'Invalid report timeline response from server.',
// //     );
// //   }

// //   // ==================================================
// //   // ADMIN
// //   // GET ALL REPORTS
// //   // ==================================================

// //   static Future<List<DamageReport>>
// //       getAdminReports() async {
// //     final headers = await _authHeaders();

// //     final response = await http
// //         .get(
// //           Uri.parse(
// //             '$baseUrl/admin/reports',
// //           ),
// //           headers: headers,
// //         )
// //         .timeout(
// //           const Duration(
// //             seconds: 30,
// //           ),
// //         );

// //     final data = _decodeResponse(response);

// //     if (data is List) {
// //       return data
// //           .map(
// //             (item) => DamageReport.fromJson(
// //               Map<String, dynamic>.from(
// //                 item,
// //               ),
// //             ),
// //           )
// //           .toList();
// //     }

// //     throw Exception(
// //       'Invalid reports response from server.',
// //     );
// //   }

// //   // ==================================================
// //   // ADMIN
// //   // GET SINGLE REPORT
// //   // ==================================================

// //   static Future<Map<String, dynamic>>
// //       getAdminReport(
// //     int reportId,
// //   ) async {
// //     final headers = await _authHeaders();

// //     final response = await http
// //         .get(
// //           Uri.parse(
// //             '$baseUrl/admin/reports/$reportId',
// //           ),
// //           headers: headers,
// //         )
// //         .timeout(
// //           const Duration(
// //             seconds: 30,
// //           ),
// //         );

// //     final data = _decodeResponse(response);

// //     if (data is Map) {
// //       return Map<String, dynamic>.from(
// //         data,
// //       );
// //     }

// //     throw Exception(
// //       'Invalid report response from server.',
// //     );
// //   }

// //   // ==================================================
// //   // ADMIN
// //   // GET DASHBOARD SUMMARY
// //   // ==================================================

// //   static Future<Map<String, dynamic>>
// //       getAdminSummary() async {
// //     final headers = await _authHeaders();

// //     final response = await http
// //         .get(
// //           Uri.parse(
// //             '$baseUrl/admin/summary',
// //           ),
// //           headers: headers,
// //         )
// //         .timeout(
// //           const Duration(
// //             seconds: 30,
// //           ),
// //         );

// //     final data = _decodeResponse(response);

// //     if (data is Map) {
// //       return Map<String, dynamic>.from(
// //         data,
// //       );
// //     }

// //     throw Exception(
// //       'Invalid admin summary response from server.',
// //     );
// //   }

// //   // ==================================================
// //   // ADMIN
// //   // GET DASHBOARD ANALYTICS
// //   // ==================================================

// //   static Future<Map<String, dynamic>>
// //       getAdminDashboardAnalytics() async {
// //     final headers = await _authHeaders();

// //     final response = await http
// //         .get(
// //           Uri.parse(
// //             '$baseUrl/admin/dashboard/analytics',
// //           ),
// //           headers: headers,
// //         )
// //         .timeout(
// //           const Duration(
// //             seconds: 30,
// //           ),
// //         );

// //     final data = _decodeResponse(response);

// //     if (data is Map) {
// //       return Map<String, dynamic>.from(data);
// //     }

// //     throw Exception(
// //       'Invalid admin dashboard analytics response from server.',
// //     );
// //   }

// //   // ==================================================
// //   // ADMIN
// //   // UPDATE REPORT STATUS
// //   // ==================================================

// //   static Future<Map<String, dynamic>>
// //       updateReportStatus(
// //     int reportId,
// //     String status,
// //   ) async {
// //     final headers = await _authHeaders();

// //     final response = await http
// //         .patch(
// //           Uri.parse(
// //             '$baseUrl/admin/reports/$reportId/status',
// //           ),
// //           headers: headers,
// //           body: jsonEncode({
// //             'status': status,
// //           }),
// //         )
// //         .timeout(
// //           const Duration(
// //             seconds: 30,
// //           ),
// //         );

// //     final data = _decodeResponse(response);

// //     if (data is Map) {
// //       return Map<String, dynamic>.from(
// //         data,
// //       );
// //     }

// //     throw Exception(
// //       'Invalid status update response from server.',
// //     );
// //   }

// //   // ==================================================
// //   // EXISTING ADMIN SCREENS
// //   // BACKWARD COMPATIBILITY
// //   // ==================================================
// //   //
// //   // Your existing:
// //   // - report_history_screen.dart
// //   // - map_screen.dart
// //   //
// //   // currently call:
// //   //
// //   // ApiService.getReports()
// //   //
// //   // We keep this method so those screens continue
// //   // working without modification.
// //   //
// //   // It now securely uses:
// //   //
// //   // GET /admin/reports
// //   //
// //   // instead of the old public GET /reports.
// //   // ==================================================

// //   static Future<List<DamageReport>>
// //       getReports() async {
// //     return getAdminReports();
// //   }

// //   // ==================================================
// //   // USER
// //   // NOTIFICATIONS
// //   // ==================================================

// //   static Future<List<Map<String, dynamic>>> getNotifications() async {
// //     final headers = await _authHeaders();

// //     final response = await http
// //         .get(
// //           Uri.parse('$baseUrl/notifications'),
// //           headers: headers,
// //         )
// //         .timeout(
// //           const Duration(seconds: 30),
// //         );

// //     final data = _decodeResponse(response);

// //     if (data is List) {
// //       return data
// //           .map(
// //             (item) => Map<String, dynamic>.from(item as Map),
// //           )
// //           .toList();
// //     }

// //     throw Exception(
// //       'Invalid notifications response from server.',
// //     );
// //   }

// //   static Future<int> getUnreadNotificationCount() async {
// //     final headers = await _authHeaders();

// //     final response = await http
// //         .get(
// //           Uri.parse('$baseUrl/notifications/unread-count'),
// //           headers: headers,
// //         )
// //         .timeout(
// //           const Duration(seconds: 30),
// //         );

// //     final data = _decodeResponse(response);

// //     if (data is Map) {
// //       final value = data['unread_count'];

// //       if (value is int) {
// //         return value;
// //       }

// //       if (value is num) {
// //         return value.toInt();
// //       }

// //       return int.tryParse(value?.toString() ?? '') ?? 0;
// //     }

// //     throw Exception(
// //       'Invalid unread notification count response from server.',
// //     );
// //   }

// //   static Future<Map<String, dynamic>> markNotificationAsRead(
// //     int notificationId,
// //   ) async {
// //     final headers = await _authHeaders();

// //     final response = await http
// //         .patch(
// //           Uri.parse(
// //             '$baseUrl/notifications/$notificationId/read',
// //           ),
// //           headers: headers,
// //         )
// //         .timeout(
// //           const Duration(seconds: 30),
// //         );

// //     final data = _decodeResponse(response);

// //     if (data is Map) {
// //       return Map<String, dynamic>.from(data);
// //     }

// //     throw Exception(
// //       'Invalid mark-notification-read response from server.',
// //     );
// //   }

// //   static Future<Map<String, dynamic>> markAllNotificationsAsRead() async {
// //     final headers = await _authHeaders();

// //     final response = await http
// //         .patch(
// //           Uri.parse('$baseUrl/notifications/read-all'),
// //           headers: headers,
// //         )
// //         .timeout(
// //           const Duration(seconds: 30),
// //         );

// //     final data = _decodeResponse(response);

// //     if (data is Map) {
// //       return Map<String, dynamic>.from(data);
// //     }

// //     throw Exception(
// //       'Invalid mark-all-notifications-read response from server.',
// //     );
// //   }

// // }



//   static Future<Map<String, dynamic>> submitReport({
//     required String imagePath,
//     required String address,
//     required double latitude,
//     required double longitude,
//     required String buildingType,
//     required String locationSensitivity,
//     required String observedCondition,
//     String description = '',
//   }) async {
//     final token = await SessionService.getToken();

//     if (token == null || token.trim().isEmpty) {
//       throw Exception(
//         'Authentication session not found. Please sign in again.',
//       );
//     }

//     final request = http.MultipartRequest(
//       'POST',
//       Uri.parse('$baseUrl/report'),
//     );

//     request.headers['Authorization'] = 'Bearer $token';
//     request.headers['Accept'] = 'application/json';

//     request.fields['address'] = address;
//     request.fields['latitude'] = latitude.toString();
//     request.fields['longitude'] = longitude.toString();
//     request.fields['building_type'] = buildingType;
//     request.fields['location_sensitivity'] = locationSensitivity;
//     request.fields['observed_condition'] = observedCondition;
//     request.fields['description'] = description.trim();

//     request.files.add(
//       await http.MultipartFile.fromPath(
//         'file',
//         imagePath,
//       ),
//     );

//     try {
//       // Report submission includes image upload, AI inference,
//       // duplicate checking, priority calculation and database storage.
//       final streamedResponse =
//           await request.send().timeout(
//         const Duration(minutes: 3),
//       );

//       final response =
//           await http.Response.fromStream(
//         streamedResponse,
//       ).timeout(
//         const Duration(minutes: 3),
//       );

//       final data = _decodeResponse(response);

//       if (data is Map) {
//         return Map<String, dynamic>.from(data);
//       }

//       throw Exception(
//         'Invalid report response from server.',
//       );
//     } on TimeoutException {
//       throw Exception(
//         'Report processing took too long. Please check that the backend '
//         'server is running and try again.',
//       );
//     } on SocketException {
//       throw Exception(
//         'Unable to connect to the server. Please check that your phone '
//         'and computer are on the same network and that the backend is running.',
//       );
//     } on http.ClientException catch (e) {
//       throw Exception(
//         'Network request failed: ${e.message}',
//       );
//     }
//   }

//   // ==================================================
//   // USER
//   // GET MY REPORTS
//   // ==================================================

//   static Future<List<DamageReport>>
//       getMyReports() async {
//     final headers = await _authHeaders();

//     final response = await http
//         .get(
//           Uri.parse(
//             '$baseUrl/reports/me',
//           ),
//           headers: headers,
//         )
//         .timeout(
//           const Duration(
//             seconds: 30,
//           ),
//         );

//     final data = _decodeResponse(response);

//     if (data is List) {
//       return data
//           .map(
//             (item) => DamageReport.fromJson(
//               Map<String, dynamic>.from(
//                 item,
//               ),
//             ),
//           )
//           .toList();
//     }

//     throw Exception(
//       'Invalid reports response from server.',
//     );
//   }

//   // ==================================================
//   // USER
//   // GET ONE OF MY REPORTS
//   // ==================================================

//   static Future<Map<String, dynamic>>
//       getMyReport(
//     int reportId,
//   ) async {
//     final headers = await _authHeaders();

//     final response = await http
//         .get(
//           Uri.parse(
//             '$baseUrl/reports/me/$reportId',
//           ),
//           headers: headers,
//         )
//         .timeout(
//           const Duration(
//             seconds: 30,
//           ),
//         );

//     final data = _decodeResponse(response);

//     if (data is Map) {
//       return Map<String, dynamic>.from(
//         data,
//       );
//     }

//     throw Exception(
//       'Invalid report response from server.',
//     );
//   }

// // ==================================================
// // USER
// // REPORT SAME DAMAGE AGAIN
// // ==================================================

// static Future<Map<String, dynamic>>
//     reportAgain(
//   int reportId,
// ) async {
//   final headers =
//       await _authHeaders();

//   final response = await http
//       .post(
//         Uri.parse(
//           '$baseUrl/reports/me/$reportId/report-again',
//         ),
//         headers: headers,
//       )
//       .timeout(
//         const Duration(
//           seconds: 30,
//         ),
//       );

//   final data =
//       _decodeResponse(response);

//   if (data is Map) {
//     return Map<String, dynamic>.from(
//       data,
//     );
//   }

//   throw Exception(
//     'Invalid report-again response from server.',
//   );
// }
//   // ==================================================
//   // USER
//   // GET REPORT STATUS TIMELINE
//   // ==================================================

//   static Future<Map<String, dynamic>> getReportTimeline(
//     int reportId,
//   ) async {
//     final headers = await _authHeaders();

//     final response = await http
//         .get(
//           Uri.parse(
//             '$baseUrl/reports/me/$reportId/timeline',
//           ),
//           headers: headers,
//         )
//         .timeout(
//           const Duration(seconds: 30),
//         );

//     final data = _decodeResponse(response);

//     if (data is Map) {
//       return Map<String, dynamic>.from(data);
//     }

//     throw Exception(
//       'Invalid report timeline response from server.',
//     );
//   }

//   // ==================================================
//   // ADMIN
//   // GET ALL REPORTS
//   // ==================================================

//   static Future<List<DamageReport>>
//       getAdminReports() async {
//     final headers = await _authHeaders();

//     final response = await http
//         .get(
//           Uri.parse(
//             '$baseUrl/admin/reports',
//           ),
//           headers: headers,
//         )
//         .timeout(
//           const Duration(
//             seconds: 30,
//           ),
//         );

//     final data = _decodeResponse(response);

//     if (data is List) {
//       return data
//           .map(
//             (item) => DamageReport.fromJson(
//               Map<String, dynamic>.from(
//                 item,
//               ),
//             ),
//           )
//           .toList();
//     }

//     throw Exception(
//       'Invalid reports response from server.',
//     );
//   }

//   // ==================================================
//   // ADMIN
//   // GET SINGLE REPORT
//   // ==================================================

//   static Future<Map<String, dynamic>>
//       getAdminReport(
//     int reportId,
//   ) async {
//     final headers = await _authHeaders();

//     final response = await http
//         .get(
//           Uri.parse(
//             '$baseUrl/admin/reports/$reportId',
//           ),
//           headers: headers,
//         )
//         .timeout(
//           const Duration(
//             seconds: 30,
//           ),
//         );

//     final data = _decodeResponse(response);

//     if (data is Map) {
//       return Map<String, dynamic>.from(
//         data,
//       );
//     }

//     throw Exception(
//       'Invalid report response from server.',
//     );
//   }

//   // ==================================================
//   // ADMIN
//   // GET DASHBOARD SUMMARY
//   // ==================================================

//   static Future<Map<String, dynamic>>
//       getAdminSummary() async {
//     final headers = await _authHeaders();

//     final response = await http
//         .get(
//           Uri.parse(
//             '$baseUrl/admin/summary',
//           ),
//           headers: headers,
//         )
//         .timeout(
//           const Duration(
//             seconds: 30,
//           ),
//         );

//     final data = _decodeResponse(response);

//     if (data is Map) {
//       return Map<String, dynamic>.from(
//         data,
//       );
//     }

//     throw Exception(
//       'Invalid admin summary response from server.',
//     );
//   }

//   // ==================================================
//   // ADMIN
//   // GET DASHBOARD ANALYTICS
//   // ==================================================

//   static Future<Map<String, dynamic>>
//       getAdminDashboardAnalytics() async {
//     final headers = await _authHeaders();

//     final response = await http
//         .get(
//           Uri.parse(
//             '$baseUrl/admin/dashboard/analytics',
//           ),
//           headers: headers,
//         )
//         .timeout(
//           const Duration(
//             seconds: 30,
//           ),
//         );

//     final data = _decodeResponse(response);

//     if (data is Map) {
//       return Map<String, dynamic>.from(data);
//     }

//     throw Exception(
//       'Invalid admin dashboard analytics response from server.',
//     );
//   }

//   // ==================================================
//   // ADMIN
//   // UPDATE REPORT STATUS
//   // ==================================================

//   static Future<Map<String, dynamic>>
//       updateReportStatus(
//     int reportId,
//     String status,
//   ) async {
//     final headers = await _authHeaders();

//     final response = await http
//         .patch(
//           Uri.parse(
//             '$baseUrl/admin/reports/$reportId/status',
//           ),
//           headers: headers,
//           body: jsonEncode({
//             'status': status,
//           }),
//         )
//         .timeout(
//           const Duration(
//             seconds: 30,
//           ),
//         );

//     final data = _decodeResponse(response);

//     if (data is Map) {
//       return Map<String, dynamic>.from(
//         data,
//       );
//     }

//     throw Exception(
//       'Invalid status update response from server.',
//     );
//   }

//   // ==================================================
//   // EXISTING ADMIN SCREENS
//   // BACKWARD COMPATIBILITY
//   // ==================================================
//   //
//   // Your existing:
//   // - report_history_screen.dart
//   // - map_screen.dart
//   //
//   // currently call:
//   //
//   // ApiService.getReports()
//   //
//   // We keep this method so those screens continue
//   // working without modification.
//   //
//   // It now securely uses:
//   //
//   // GET /admin/reports
//   //
//   // instead of the old public GET /reports.
//   // ==================================================

//   static Future<List<DamageReport>>
//       getReports() async {
//     return getAdminReports();
//   }

//   // ==================================================
//   // USER
//   // NOTIFICATIONS
//   // ==================================================

//   static Future<List<Map<String, dynamic>>> getNotifications() async {
//     final headers = await _authHeaders();

//     final response = await http
//         .get(
//           Uri.parse('$baseUrl/notifications'),
//           headers: headers,
//         )
//         .timeout(
//           const Duration(seconds: 30),
//         );

//     final data = _decodeResponse(response);

//     if (data is List) {
//       return data
//           .map(
//             (item) => Map<String, dynamic>.from(item as Map),
//           )
//           .toList();
//     }

//     throw Exception(
//       'Invalid notifications response from server.',
//     );
//   }

//   static Future<int> getUnreadNotificationCount() async {
//     final headers = await _authHeaders();

//     final response = await http
//         .get(
//           Uri.parse('$baseUrl/notifications/unread-count'),
//           headers: headers,
//         )
//         .timeout(
//           const Duration(seconds: 30),
//         );

//     final data = _decodeResponse(response);

//     if (data is Map) {
//       final value = data['unread_count'];

//       if (value is int) {
//         return value;
//       }

//       if (value is num) {
//         return value.toInt();
//       }

//       return int.tryParse(value?.toString() ?? '') ?? 0;
//     }

//     throw Exception(
//       'Invalid unread notification count response from server.',
//     );
//   }

//   static Future<Map<String, dynamic>> markNotificationAsRead(
//     int notificationId,
//   ) async {
//     final headers = await _authHeaders();

//     final response = await http
//         .patch(
//           Uri.parse(
//             '$baseUrl/notifications/$notificationId/read',
//           ),
//           headers: headers,
//         )
//         .timeout(
//           const Duration(seconds: 30),
//         );

//     final data = _decodeResponse(response);

//     if (data is Map) {
//       return Map<String, dynamic>.from(data);
//     }

//     throw Exception(
//       'Invalid mark-notification-read response from server.',
//     );
//   }

//   static Future<Map<String, dynamic>> markAllNotificationsAsRead() async {
//     final headers = await _authHeaders();

//     final response = await http
//         .patch(
//           Uri.parse('$baseUrl/notifications/read-all'),
//           headers: headers,
//         )
//         .timeout(
//           const Duration(seconds: 30),
//         );

//     final data = _decodeResponse(response);

//     if (data is Map) {
//       return Map<String, dynamic>.from(data);
//     }

//     throw Exception(
//       'Invalid mark-all-notifications-read response from server.',
//     );
//   }

// }
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/report.dart';
import 'session_service.dart';

class ApiService {
  // ==================================================
  // BASE URL
  // ==================================================

  static const String baseUrl =
      'https://smart-damage-system.onrender.com';

  // ==================================================
  // AUTH HEADERS
  // ==================================================

  static Future<Map<String, String>> _authHeaders() async {
    final token = await SessionService.getToken();

    if (token == null || token.trim().isEmpty) {
      throw Exception(
        'Authentication session not found. Please sign in again.',
      );
    }

    return {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  // ==================================================
  // RESPONSE HANDLER
  // ==================================================

  static dynamic _decodeResponse(
    http.Response response,
  ) {
    dynamic data;

    try {
      if (response.body.trim().isNotEmpty) {
        data = jsonDecode(response.body);
      }
    } catch (_) {
      data = null;
    }

    // Successful response
    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      return data;
    }

    // Default error
    String message =
        'Request failed (${response.statusCode}).';

    // FastAPI normally returns:
    // {"detail": "..."}
    if (data is Map && data['detail'] != null) {
      message = data['detail'].toString();
    } else if (response.body.trim().isNotEmpty) {
      message = response.body;
    }

    throw Exception(message);
  }

  // ==================================================
  // DAMAGE IMAGE URL
  // ==================================================

  static String? getDamageImageUrl(
    String? imagePath,
  ) {
    if (imagePath == null ||
        imagePath.trim().isEmpty) {
      return null;
    }

    String normalized =
        imagePath.trim().replaceAll('\\', '/');

    if (normalized.startsWith('http://') ||
        normalized.startsWith('https://')) {
      return normalized;
    }

    final uploadsIndex =
        normalized.indexOf('uploads/');

    if (uploadsIndex >= 0) {
      normalized =
          normalized.substring(uploadsIndex);
    } else {
      normalized =
          'uploads/${normalized.split('/').last}';
    }

    return '$baseUrl/$normalized';
  }

  // ==================================================
  // USER
  // SUBMIT DAMAGE REPORT
  // ==================================================

  static Future<Map<String, dynamic>> submitReport({
    required String imagePath,
    required String address,
    required double latitude,
    required double longitude,
    required String buildingType,
    required String locationSensitivity,
    required String observedCondition,
    String description = '',
  }) async {
    final token = await SessionService.getToken();

    if (token == null || token.trim().isEmpty) {
      throw Exception(
        'Authentication session not found. Please sign in again.',
      );
    }

    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/report'),
    );

    request.headers['Authorization'] = 'Bearer $token';
    request.headers['Accept'] = 'application/json';

    request.fields['address'] = address;
    request.fields['latitude'] = latitude.toString();
    request.fields['longitude'] = longitude.toString();
    request.fields['building_type'] = buildingType;
    request.fields['location_sensitivity'] = locationSensitivity;
    request.fields['observed_condition'] = observedCondition;
    request.fields['description'] = description.trim();

    request.files.add(
      await http.MultipartFile.fromPath(
        'file',
        imagePath,
      ),
    );

    try {
      // Report submission includes image upload, AI inference,
      // duplicate checking, priority calculation and database storage.
      final streamedResponse =
          await request.send().timeout(
        const Duration(minutes: 3),
      );

      final response =
          await http.Response.fromStream(
        streamedResponse,
      ).timeout(
        const Duration(minutes: 3),
      );

      final data = _decodeResponse(response);

      if (data is Map) {
        return Map<String, dynamic>.from(data);
      }

      throw Exception(
        'Invalid report response from server.',
      );
    } on TimeoutException {
      throw Exception(
        'Report processing took too long. Please check that the backend '
        'server is running and try again.',
      );
    } on SocketException {
      throw Exception(
        'Unable to connect to the server. Please check that your phone '
        'and computer are on the same network and that the backend is running.',
      );
    } on http.ClientException catch (e) {
      throw Exception(
        'Network request failed: ${e.message}',
      );
    }
  }

  // ==================================================
  // USER
  // GET MY REPORTS
  // ==================================================

  static Future<List<DamageReport>>
      getMyReports() async {
    final headers = await _authHeaders();

    final response = await http
        .get(
          Uri.parse(
            '$baseUrl/reports/me',
          ),
          headers: headers,
        )
        .timeout(
          const Duration(
            seconds: 30,
          ),
        );

    final data = _decodeResponse(response);

    if (data is List) {
      return data
          .map(
            (item) => DamageReport.fromJson(
              Map<String, dynamic>.from(
                item,
              ),
            ),
          )
          .toList();
    }

    throw Exception(
      'Invalid reports response from server.',
    );
  }

  // ==================================================
  // USER
  // GET ONE OF MY REPORTS
  // ==================================================

  static Future<Map<String, dynamic>>
      getMyReport(
    int reportId,
  ) async {
    final headers = await _authHeaders();

    final response = await http
        .get(
          Uri.parse(
            '$baseUrl/reports/me/$reportId',
          ),
          headers: headers,
        )
        .timeout(
          const Duration(
            seconds: 30,
          ),
        );

    final data = _decodeResponse(response);

    if (data is Map) {
      return Map<String, dynamic>.from(
        data,
      );
    }

    throw Exception(
      'Invalid report response from server.',
    );
  }

// ==================================================
// USER
// REPORT SAME DAMAGE AGAIN
// ==================================================

static Future<Map<String, dynamic>>
    reportAgain(
  int reportId,
) async {
  final headers =
      await _authHeaders();

  final response = await http
      .post(
        Uri.parse(
          '$baseUrl/reports/me/$reportId/report-again',
        ),
        headers: headers,
      )
      .timeout(
        const Duration(
          seconds: 30,
        ),
      );

  final data =
      _decodeResponse(response);

  if (data is Map) {
    return Map<String, dynamic>.from(
      data,
    );
  }

  throw Exception(
    'Invalid report-again response from server.',
  );
}
  // ==================================================
  // USER
  // GET REPORT STATUS TIMELINE
  // ==================================================

  static Future<Map<String, dynamic>> getReportTimeline(
    int reportId,
  ) async {
    final headers = await _authHeaders();

    final response = await http
        .get(
          Uri.parse(
            '$baseUrl/reports/me/$reportId/timeline',
          ),
          headers: headers,
        )
        .timeout(
          const Duration(seconds: 30),
        );

    final data = _decodeResponse(response);

    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }

    throw Exception(
      'Invalid report timeline response from server.',
    );
  }

  // ==================================================
  // ADMIN
  // GET ALL REPORTS
  // ==================================================

  static Future<List<DamageReport>>
      getAdminReports() async {
    final headers = await _authHeaders();

    final response = await http
        .get(
          Uri.parse(
            '$baseUrl/admin/reports',
          ),
          headers: headers,
        )
        .timeout(
          const Duration(
            seconds: 30,
          ),
        );

    final data = _decodeResponse(response);

    if (data is List) {
      return data
          .map(
            (item) => DamageReport.fromJson(
              Map<String, dynamic>.from(
                item,
              ),
            ),
          )
          .toList();
    }

    throw Exception(
      'Invalid reports response from server.',
    );
  }

  // ==================================================
  // ADMIN
  // GET SINGLE REPORT
  // ==================================================

  static Future<Map<String, dynamic>>
      getAdminReport(
    int reportId,
  ) async {
    final headers = await _authHeaders();

    final response = await http
        .get(
          Uri.parse(
            '$baseUrl/admin/reports/$reportId',
          ),
          headers: headers,
        )
        .timeout(
          const Duration(
            seconds: 30,
          ),
        );

    final data = _decodeResponse(response);

    if (data is Map) {
      return Map<String, dynamic>.from(
        data,
      );
    }

    throw Exception(
      'Invalid report response from server.',
    );
  }

  // ==================================================
  // ADMIN
  // GET DASHBOARD SUMMARY
  // ==================================================

  static Future<Map<String, dynamic>>
      getAdminSummary() async {
    final headers = await _authHeaders();

    final response = await http
        .get(
          Uri.parse(
            '$baseUrl/admin/summary',
          ),
          headers: headers,
        )
        .timeout(
          const Duration(
            seconds: 30,
          ),
        );

    final data = _decodeResponse(response);

    if (data is Map) {
      return Map<String, dynamic>.from(
        data,
      );
    }

    throw Exception(
      'Invalid admin summary response from server.',
    );
  }

  // ==================================================
  // ADMIN
  // GET DASHBOARD ANALYTICS
  // ==================================================

  static Future<Map<String, dynamic>>
      getAdminDashboardAnalytics() async {
    final headers = await _authHeaders();

    final response = await http
        .get(
          Uri.parse(
            '$baseUrl/admin/dashboard/analytics',
          ),
          headers: headers,
        )
        .timeout(
          const Duration(
            seconds: 30,
          ),
        );

    final data = _decodeResponse(response);

    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }

    throw Exception(
      'Invalid admin dashboard analytics response from server.',
    );
  }

  // ==================================================
  // ADMIN
  // UPDATE REPORT STATUS
  // ==================================================

  static Future<Map<String, dynamic>>
      updateReportStatus(
    int reportId,
    String status,
  ) async {
    final headers = await _authHeaders();

    final response = await http
        .patch(
          Uri.parse(
            '$baseUrl/admin/reports/$reportId/status',
          ),
          headers: headers,
          body: jsonEncode({
            'status': status,
          }),
        )
        .timeout(
          const Duration(
            seconds: 30,
          ),
        );

    final data = _decodeResponse(response);

    if (data is Map) {
      return Map<String, dynamic>.from(
        data,
      );
    }

    throw Exception(
      'Invalid status update response from server.',
    );
  }

  // ==================================================
  // EXISTING ADMIN SCREENS
  // BACKWARD COMPATIBILITY
  // ==================================================
  //
  // Your existing:
  // - report_history_screen.dart
  // - map_screen.dart
  //
  // currently call:
  //
  // ApiService.getReports()
  //
  // We keep this method so those screens continue
  // working without modification.
  //
  // It now securely uses:
  //
  // GET /admin/reports
  //
  // instead of the old public GET /reports.
  // ==================================================

  static Future<List<DamageReport>>
      getReports() async {
    return getAdminReports();
  }

  // ==================================================
  // USER
  // NOTIFICATIONS
  // ==================================================

  static Future<List<Map<String, dynamic>>> getNotifications() async {
    final headers = await _authHeaders();

    final response = await http
        .get(
          Uri.parse('$baseUrl/notifications'),
          headers: headers,
        )
        .timeout(
          const Duration(seconds: 30),
        );

    final data = _decodeResponse(response);

    if (data is List) {
      return data
          .map(
            (item) => Map<String, dynamic>.from(item as Map),
          )
          .toList();
    }

    throw Exception(
      'Invalid notifications response from server.',
    );
  }

  static Future<int> getUnreadNotificationCount() async {
    final headers = await _authHeaders();

    final response = await http
        .get(
          Uri.parse('$baseUrl/notifications/unread-count'),
          headers: headers,
        )
        .timeout(
          const Duration(seconds: 30),
        );

    final data = _decodeResponse(response);

    if (data is Map) {
      final value = data['unread_count'];

      if (value is int) {
        return value;
      }

      if (value is num) {
        return value.toInt();
      }

      return int.tryParse(value?.toString() ?? '') ?? 0;
    }

    throw Exception(
      'Invalid unread notification count response from server.',
    );
  }

  static Future<Map<String, dynamic>> markNotificationAsRead(
    int notificationId,
  ) async {
    final headers = await _authHeaders();

    final response = await http
        .patch(
          Uri.parse(
            '$baseUrl/notifications/$notificationId/read',
          ),
          headers: headers,
        )
        .timeout(
          const Duration(seconds: 30),
        );

    final data = _decodeResponse(response);

    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }

    throw Exception(
      'Invalid mark-notification-read response from server.',
    );
  }

  static Future<Map<String, dynamic>> markAllNotificationsAsRead() async {
    final headers = await _authHeaders();

    final response = await http
        .patch(
          Uri.parse('$baseUrl/notifications/read-all'),
          headers: headers,
        )
        .timeout(
          const Duration(seconds: 30),
        );

    final data = _decodeResponse(response);

    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }

    throw Exception(
      'Invalid mark-all-notifications-read response from server.',
    );
  }

}