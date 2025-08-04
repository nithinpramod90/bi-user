import 'dart:developer';
import 'dart:io';

import 'package:brands_info/network/api_constants.dart';
import 'package:brands_info/utils/secure_storage.dart';
import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: ApiConstants.apiurl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  Future<bool> _tryRefreshToken() async {
    final refreshToken = await SecureStorage.getRefreshToken();
    if (refreshToken == null) return false;

    try {
      final resp = await _dio.post(
        '/api/token/refresh/',
        data: {'refresh': refreshToken},
      );

      if (resp.statusCode == 200 && resp.data['access'] != null) {
        final newAccess = resp.data['access'] as String;
        await SecureStorage.saveSession(newAccess);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // void _goToLogin() {
  //   SecureStorage.clearSession();
  //   SecureStorage.setIsLogin('no');
  // }

  // ignore: unused_element
  Future<Response> _authenticatedRequest(
    Future<Response> Function(Options opts) requestFn,
  ) async {
    // 1) Build initial headers
    final headers = <String, String>{};
    final loginStatus = await SecureStorage.isLogin();
    if (loginStatus == 'yes') {
      final token = await SecureStorage.getSessionId();
      if (token?.isNotEmpty == true) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    Options opts = Options(headers: headers);
    Response resp;

    try {
      resp = await requestFn(opts);
      return resp;
    } on DioException catch (err) {
      // Only intercept 401 Unauthorized
      if (err.response?.statusCode == 401) {
        final refreshed = await _tryRefreshToken();
        if (refreshed) {
          // Retry once with new token
          final newToken = await SecureStorage.getSessionId();
          headers['Authorization'] = 'Bearer $newToken';
          opts = Options(headers: headers);
          resp = await requestFn(opts);
          return resp;
        } else {
          // Refresh failed → force logout
          // _goToLogin();
          SecureStorage.clearAuthData();
          // never returns
          throw RefreshTokenExpiredException();
        }
      }
      // rethrow other errors
      rethrow;
    }
  }

  Future<dynamic> get(String endpoint) async {
    try {
      // Retrieve the session ID (token) from secure storage
      String? sessionId = await SecureStorage.getSessionId();

      // Add the Authorization header
      final response = await _dio.get(
        endpoint,
        options: Options(
          headers: {
            "Authorization": "Bearer $sessionId",
          },
        ),
      );
      log('apiresponse:${response.data}');
      return response.data;
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  // ignore: non_constant_identifier_names
  Future<dynamic> get_u(String endpoint) async {
    final response = await _authenticatedRequest((opts) {
      return _dio.get(endpoint, options: opts);
    });
    log('GET $endpoint → ${response.data}');
    return response.data;
  }

  Future<Response> post(String endpoint, Map<String, dynamic> data,
      {bool useSession = false, bool isMultipart = false}) async {
    try {
      Map<String, String> headers = {
        "Content-Type":
            isMultipart ? "multipart/form-data" : "application/json",
      };

      if (useSession) {
        String? sessionId = await SecureStorage.getSessionId();
        if (sessionId != null) {
          headers["Authorization"] = "Bearer $sessionId";
        }
      }

      FormData formData = FormData();

      // Add text fields
      data.forEach((key, value) {
        if (value is String || value is int || value is double) {
          formData.fields.add(MapEntry(key, value.toString()));
        }
      });

      // Attach images
      if (data.containsKey("images[]") && data["images[]"] is List<File>) {
        for (File file in data["images[]"]) {
          formData.files.add(MapEntry(
            "images[]",
            MultipartFile.fromFileSync(file.path,
                filename: file.path.split('/').last),
          ));
        }
      }

      final response = await _dio.post(
        endpoint,
        data: isMultipart ? formData : data,
        options: Options(headers: headers),
      );

      log('Response: ${response.data}');
      return response;
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  // ignore: non_constant_identifier_names
  Future<dynamic> post_u(
    String endpoint,
    Map<String, dynamic> data, {
    bool useSession = false,
    bool isMultipart = false,
  }) async {
    // A helper to actually perform the request with given headers/options
    Future<Response> call(Options opts) {
      if (!isMultipart) {
        // Simple JSON body
        return _dio.post(endpoint, data: data, options: opts);
      }

      // Build FormData body for multipart
      final formData = FormData();

      // 1) Add all scalar fields
      for (final entry in data.entries) {
        final key = entry.key;
        final value = entry.value;
        if (value is String || value is num || value is bool) {
          formData.fields.add(MapEntry(key, value.toString()));
        }
      }

      // 2) Attach files if any
      final images = data['images[]'];
      if (images is List<File>) {
        for (final file in images) {
          formData.files.add(
            MapEntry(
              'images[]',
              MultipartFile.fromFileSync(
                file.path,
                filename: file.path.split('/').last,
              ),
            ),
          );
        }
      }

      // Finally post multipart
      return _dio.post(endpoint, data: formData, options: opts);
    }

    // If we need the session, go through the authenticated flow:
    if (useSession) {
      final resp = await _authenticatedRequest(call);
      log('POST $endpoint → ${resp.data}');
      return resp;
    }

    // Otherwise, just post without custom headers:
    final resp = await _dio.post(endpoint, data: data);
    log('POST $endpoint → ${resp.data}');
    return resp;
  }
}

Future<Response?> fetchMapboxLocations(String query) async {
  final Dio dio = Dio();
  final apiKey =
      'pk.eyJ1Ijoic3Blbm1heGFwcDEyMyIsImEiOiJjbTRzM281bTkwMzVqMmxzNHJidmNmZXgzIn0.AhdGGztZp5NSBPd-MAZcFw';
  final url =
      "https://api.mapbox.com/geocoding/v5/mapbox.places/$query.json?access_token=$apiKey&country=in";

  try {
    final response = await dio.get(url);
    return response;
  } catch (e) {
    log("Mapbox API Error: $e");
    return null;
  }
}

Future<Response?> autoLocationPickerapi(
    String latitude, String longitude) async {
  final Dio dio = Dio();
  final apiKey = '340c1acdcdb04a0db420328033fa989c';
  final url =
      "https://api.opencagedata.com/geocode/v1/json?q=$latitude,$longitude&key=$apiKey";

  try {
    final response = await dio.get(url);
    return response;
  } catch (e) {
    log("Mapbox API Error: $e");
    return null;
  }
}

/// Thrown when both the original request and the refresh attempt fail (401).
class RefreshTokenExpiredException implements Exception {
  final String message;
  RefreshTokenExpiredException([this.message = 'Refresh token expired']);
  @override
  String toString() => 'RefreshTokenExpiredException: $message';
}
