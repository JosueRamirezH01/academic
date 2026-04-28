import 'dart:convert';

import 'package:academic/domain/entities/auth_state.dart';
import 'package:academic/domain/entities/user.dart';
import 'package:academic/domain/repositories/auth_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/service/dio_service.dart';

const _kTokenKey       = 'auth_token';
const _kUserKey        = 'auth_user';
const _kSavedAtKey     = 'auth_saved_at';    // cuándo se guardó la sesión
const _kLastCheckKey   = 'auth_last_check';  // última vez que se verificó

const _kSessionMaxDays  = 7;   // sesión expira a los 7 días
const _kCheckEveryHours = 6;   // verificar servidor cada 6 horas

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dio = ref.read(dioProvider);
  return AuthRepositoryImpl(dio: dio);
});

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    Dio? dio,
    FlutterSecureStorage? storage,
  })
      : _dio = dio ?? DioService.instance.dio,
        _storage = storage ?? const FlutterSecureStorage();

  final Dio _dio;
  final FlutterSecureStorage _storage;

  @override
  Future<AuthState> login(
      {required String username, required String password,}) async {
    try {
      final response = await _dio.post(
        '/token/',
        data: {
          'username': username,
          'password': password,
        },
      );

      final authState = AuthState.fromJson(
        response.data as Map<String, dynamic>,
      );

      await saveToken(authState.access!);
      await _saveUser(authState.user_data!);
      await _saveTimestamps(); // guarda cuándo se logueó

      return authState.copyWith(isAuthenticated: true);
    } catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> logout() async {
    await Future.wait([
      _storage.delete(key: _kTokenKey),
      _storage.delete(key: _kUserKey),
      _storage.delete(key: _kSavedAtKey),
      _storage.delete(key: _kLastCheckKey),
    ]);
  }

  @override
  Future<AuthState?> getStoredSession() async {
    try {
      final token = await _storage.read(key: _kTokenKey);
      final userJson = await _storage.read(key: _kUserKey);

      if (token == null || userJson == null) return null;

      // Verificar que la sesión no haya expirado
      if (await _isSessionExpired()) {
        await logout();
        return null;
      }

      final user = User.fromJson(
        jsonDecode(userJson) as Map<String, dynamic>,
      );

      return AuthState(
        access: token,
        user_data: user,
        isAuthenticated: true,
      );
    } catch (_) {
      return null;
    }
  }


  @override
  Future<void> saveToken(String token) async {
    await _storage.write(key: _kTokenKey, value: token);
  }

  // ─── PRIVATE ──────────────────────────────────────────────────────────────
  Future<void> _saveUser(User user) async {
    await _storage.write(
      key: _kUserKey,
      value: jsonEncode(user.toJson()),
    );
  }

  Future<void> _saveTimestamps() async {
    final now = DateTime
        .now()
        .millisecondsSinceEpoch
        .toString();
    await Future.wait([
      _storage.write(key: _kSavedAtKey, value: now),
      _storage.write(key: _kLastCheckKey, value: now),
    ]);
  }

  Future<bool> _isSessionExpired() async {
    try {
      final raw = await _storage.read(key: _kSavedAtKey);
      if (raw == null) return false;

      final savedAt = DateTime.fromMillisecondsSinceEpoch(int.parse(raw));
      return DateTime
          .now()
          .difference(savedAt)
          .inDays >= _kSessionMaxDays;
    } catch (_) {
      return false;
    }
  }

  Exception _handleError(dynamic error) {
    if (error is DioException) {
      final data = error.response?.data;

      if (data is Map) {
        if (data.containsKey('detail')) {
          return Exception(data['detail'].toString());
        }
        if (data.containsKey('non_field_errors')) {
          final errors = data['non_field_errors'];
          if (errors is List && errors.isNotEmpty) {
            return Exception(errors.first.toString());
          }
        }
        final first = data.values.first;
        if (first is List && first.isNotEmpty) {
          return Exception(first.first.toString());
        }
        return Exception(first.toString());
      }

      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        return Exception('Tiempo de conexión agotado. Verifica tu internet.');
      }
      if (error.type == DioExceptionType.connectionError) {
        return Exception('Sin conexión. Verifica tu internet.');
      }
    }

    return Exception('Credenciales incorrectas. Inténtalo de nuevo.');
  }

  @override
  Future<User?> register(String email, String password, String fullName) async {
    try {
      final parts = fullName.trim().split(' ');
      final firstName = parts.isNotEmpty ? parts.first : '';
      final lastName = parts.length > 1 ? parts.sublist(1).join(' ') : '';

      final response = await _dio.post(
        '/register/',
        data: {
          "username": email,
          "email": email,
          "first_name": firstName,
          "last_name": lastName,
          "password": password,
        },
      );

      final data = response.data as Map<String, dynamic>;

      final userJson = data['user'];

      if (userJson == null) {
        throw Exception('No se pudo registrar el usuario');
      }

      final user = User.fromJson(userJson);

      return user;
    } catch (e) {
      throw _handleError(e);
    }
  }
}