import 'package:academic/data/repositories/auth_repository_impl.dart';
import 'package:academic/domain/entities/auth_state.dart';
import 'package:academic/domain/repositories/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.watch(authRepositoryProvider));
});

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier(this._repository) : super(const AuthState()) {
    _initialize();
  }

  final AuthRepository _repository;

  //  INIT
  Future<void> _initialize() async {
    state = state.copyWith(isLoading: true);

    try {
      final session = await _repository.getStoredSession();

      if (session == null) {
        state = state.copyWith(
          isLoading: false,
          isAuthenticated: false,
        );
        return;
      }

      // ✅ sesión válida
      state = session.copyWith(isLoading: false);
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }

  //  LOGIN
  Future<void> login({required String username, required String password,}) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final auth = await _repository.login(
        username: username,
        password: password,
      );

      state = auth.copyWith(
        isLoading: false,
        isAuthenticated: true,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: false,
        error: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  //  LOGOUT
  Future<void> logout() async {
    await _repository.logout();
    state = const AuthState();
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  Future<void> register({required String email, required String password, required String fullName,}) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _repository.register(
        email,
        password,
        fullName,
      );

      state = state.copyWith(
        isLoading: false,
        isAuthenticated: false,
      );

    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }
}