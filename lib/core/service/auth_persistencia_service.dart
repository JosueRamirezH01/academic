import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../domain/entities/auth_state.dart';
import '../../domain/entities/user.dart';

class AuthPersistenceService {
  static const _storage = FlutterSecureStorage();

  static const _kTokenKey = 'auth_token';
  static const _kUserKey = 'auth_user';
  static const _kSavedAtKey = 'auth_saved_at';
  static const _kLastCheckKey = 'auth_last_check';

  static const _sessionDays = 7;
  static const _checkHours = 6;

  /// 🔹 GUARDAR SESIÓN
  static Future<void> saveSession(String token, User user) async {
    final now = DateTime.now().millisecondsSinceEpoch.toString();

    await Future.wait([
      _storage.write(key: _kTokenKey, value: token),
      _storage.write(key: _kUserKey, value: jsonEncode(user.toJson())),
      _storage.write(key: _kSavedAtKey, value: now),
      _storage.write(key: _kLastCheckKey, value: now),
    ]);
  }

  /// 🔹 CARGAR SESIÓN
  static Future<AuthState?> loadSession() async {
    final token = await _storage.read(key: _kTokenKey);
    final userJson = await _storage.read(key: _kUserKey);

    if (token == null || userJson == null) return null;

    if (await _isExpired()) {
      await clearSession();
      return null;
    }

    final user = User.fromJson(jsonDecode(userJson));

    return AuthState(
      access: token,
      user_data: user,
      isAuthenticated: true,
    );
  }

  /// 🔹 LIMPIAR
  static Future<void> clearSession() async {
    await Future.wait([
      _storage.delete(key: _kTokenKey),
      _storage.delete(key: _kUserKey),
      _storage.delete(key: _kSavedAtKey),
      _storage.delete(key: _kLastCheckKey),
    ]);
  }

  /// 🔹 EXPIRACIÓN
  static Future<bool> _isExpired() async {
    final raw = await _storage.read(key: _kSavedAtKey);
    if (raw == null) return false;

    final saved = DateTime.fromMillisecondsSinceEpoch(int.parse(raw));
    return DateTime.now().difference(saved).inDays >= _sessionDays;
  }

  /// 🔹 CONTROL DE CHECK
  static Future<bool> shouldCheckServer() async {
    final raw = await _storage.read(key: _kLastCheckKey);
    if (raw == null) return true;

    final last = DateTime.fromMillisecondsSinceEpoch(int.parse(raw));
    return DateTime.now().difference(last).inHours >= _checkHours;
  }

  static Future<void> updateCheck() async {
    await _storage.write(
      key: _kLastCheckKey,
      value: DateTime.now().millisecondsSinceEpoch.toString(),
    );
  }
}