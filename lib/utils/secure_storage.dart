import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static final _storage = FlutterSecureStorage();

  static Future<void> saveSession(String sessionId) async {
    await _storage.write(key: "sessionid", value: sessionId);
  }

  static Future<void> saverefresh(String refreshToken) async {
    await _storage.write(key: "refresh_token", value: refreshToken);
  }

  static Future<String?> getSessionId() async {
    return await _storage.read(key: "sessionid");
  }

  static Future<String?> getRefreshToken() async {
    return await _storage.read(key: "refresh_token");
  }

  /// Clears only the session, refresh token, and login flag.
  static Future<void> clearAuthData() async {
    await Future.wait([
      _storage.delete(key: "sessionid"),
      _storage.delete(key: "refresh_token"),
      _storage.write(key: "islogin", value: null),
      _storage.write(key: "userName", value: null),
      _storage.write(key: "phoneNumber", value: null),
    ]);
  }

  static Future<void> clearSession() async {
    // existing: deletes *all* keys
    await _storage.deleteAll();
  }

  static Future<void> setLocation(String location) async {
    await _storage.write(key: "location", value: location);
  }

  static Future<String?> getLocation() async {
    return await _storage.read(key: "location");
  }

  static Future<String?> isLogin() async {
    return await _storage.read(key: "islogin");
  }

  static Future<void> setIsLogin(String? val) async {
    await _storage.write(key: "islogin", value: val);
  }

  static Future<void> setProfile(String? name, String? number) async {
    await _storage.write(key: 'userName', value: name);
    await _storage.write(key: 'phoneNumber', value: number);
  }

  static Future<String?> getName() async {
    return _storage.read(key: "userName");
  }

  static Future<String?> getNumber() async {
    return _storage.read(key: "phoneNumber");
  }
}
