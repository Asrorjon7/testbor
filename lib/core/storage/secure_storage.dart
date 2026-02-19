import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static const _storage = FlutterSecureStorage();

  static const _accessKey = "access";
  static const _refreshKey = "refresh";
  static const _authKey = "is_auth";

  static Future<void> saveAnonymous(String access, String refresh) async {
    await _storage.write(key: _accessKey, value: access);
    await _storage.write(key: _refreshKey, value: refresh);
    await _storage.write(key: _authKey, value: "false");
  }
  static Future<void> saveAuthenticated(String access, String refresh) async {
    await _storage.write(key: _accessKey, value: access);
    await _storage.write(key: _refreshKey, value: refresh);
    await _storage.write(key: _authKey, value: "true");
  }

  static Future<String?> getAccess() async {
    return _storage.read(key: _accessKey);
  }
  static Future<String?> getRefresh() async {
    return _storage.read(key: _refreshKey);
  }
  static Future<bool> isAuthenticated() async {
    final value = await _storage.read(key: _authKey);
    return value == "true";
  }

  static Future<void> clear() async {
    await _storage.deleteAll();
  }
}
