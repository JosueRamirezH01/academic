import 'package:academic/core/service/navigator_service.dart';
import 'package:academic/presentation/auth/screens/confirm_email_screen.dart';
import 'package:academic/presentation/auth/screens/forgot_password_screen.dart';
import 'package:academic/presentation/auth/screens/login_screen.dart';
import 'package:academic/presentation/auth/screens/register_screen.dart';
import 'package:academic/presentation/auth/screens/send_password_screen.dart';
import 'package:academic/presentation/video/screens/video_screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/course/quiz.dart';
import '../../presentation/auth/provider/auth_provider.dart';
import '../../presentation/auth/screens/confirm_register.dart';
import '../../presentation/home/screens/home_screen.dart';
import '../../presentation/quiz/screen/quiz_intro_screen.dart';
import '../../presentation/quiz/screen/quiz_screen.dart';

class GoRouterRefresh extends ChangeNotifier {
  GoRouterRefresh(Ref ref) {
    ref.listen(authProvider, (_, __) {
      notifyListeners();
    });
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = GoRouterRefresh(ref);

  return GoRouter(
    navigatorKey: NavigationService().navigatorKey,
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (context, state) {
      final authState = ref.read(authProvider);

      final isAuth = authState.isAuthenticated;
      final isLoading = authState.isLoading;

      final location = state.matchedLocation;

      final isAuthRoute = location == '/' ||
          location == '/register' ||
          location == '/confirm_email' ||
          location == '/forgot_password' ||
          location == '/confirm_register';

      if (isLoading) return null;
      if (!isAuth) {
        return isAuthRoute ? null : '/';
      }
      if (isAuth && isAuthRoute) {
        return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        name: 'login',
        builder: (_, _) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (_, _) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/confirm_email',
        name: 'confirm_email',
        builder: (_, _) => const ConfirmacionEmailScreen(),
      ),
      GoRoute(
        path: '/confirm_register',
        name: 'confirm_register',
        builder: (_, _) => const ConfirmRegisterScreen(),
      ),
      GoRoute(
        path: '/forgot_password',
        name: 'forgot_password',
        builder: (_, _) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/send_password',
        name: 'send_password',
        builder: (_, _) => const SendPasswordScreen(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (_, _) => const HomeScreen(),
      ),
      GoRoute(
        path: '/video_player/:id',
        name: 'video_player',
        builder:  (context, state) {
          final id = state.pathParameters['id']!;
          return VideoFeedScreen(
            courserId: id,
          );
        }
      ),
      GoRoute(
        path: '/quiz_intro',
        name: 'quiz_intro',
        builder: (context, state) {
          final quiz = state.extra as Quiz;
          return QuizIntroScreen(quiz: quiz);
        },
      ),
      GoRoute(
        path: '/quiz',
        name: 'quiz',
        builder: (context, state) {
          final quiz = state.extra as Quiz;
          return QuizScreen(quiz: quiz);
        },
      ),
      GoRoute(
        path: '/clases',
        name: 'clases',
        builder: (_, _) =>
        const Scaffold(
          body: Center(child: Text('Clases')),
        ),
      ),
      GoRoute(
        path: '/agenda',
        name: 'agenda',
        builder: (_, _) =>
        const Scaffold(
          body: Center(child: Text('Agenda')),
        ),
      ),
      GoRoute(
        path: '/perfil',
        name: 'perfil',
        builder: (_, _) =>
        const Scaffold(
          body: Center(child: Text('Perfil')),
        ),
      ),
    ],
  );
});

