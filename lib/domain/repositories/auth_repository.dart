import 'package:academic/domain/entities/auth_state.dart';

import '../entities/user.dart';

abstract class AuthRepository {
  Future<AuthState> login({required String username, required String password});
  Future<void> logout();
  Future<AuthState?> getStoredSession();
  Future<void> saveToken(String token);

  Future<User?> register(String email, String password, String fullName);

}