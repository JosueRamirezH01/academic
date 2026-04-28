import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const String _baseUrl = 'http://10.0.2.2:8000/api';
const _kTokenKey = 'auth_token';

// Provider para usar en Riverpod
final dioProvider = Provider<Dio>((ref) => DioService.instance.dio);

class DioService {
  static final DioService _instance = DioService._internal();
  static DioService get instance => _instance;

  late final Dio dio;
  final _storage = const FlutterSecureStorage();

  DioService._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Content-Type': 'application/json'},
      ),
    );
    _setupInterceptors();
  }

  void _setupInterceptors() {
    dio.interceptors.add(
      InterceptorsWrapper(
        // ─── REQUEST: inyecta el token en cada llamada ───────────────────
        onRequest: (options, handler) async {
          final token = await _storage.read(key: _kTokenKey);

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          return handler.next(options);
        },

        // ─── RESPONSE: log en desarrollo ─────────────────────────────────
        onResponse: (response, handler) {
          return handler.next(response);
        },

        // ─── ERROR: maneja 401 limpiando la sesión ────────────────────────
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            // Token inválido o expirado → limpiar sesión local
            await _storage.delete(key: _kTokenKey);
          }
          return handler.next(error);
        },
      ),
    );

    // Log en desarrollo
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
      ),
    );
  }
}