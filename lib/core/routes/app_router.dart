import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kids_app/core/routes/app_routes.dart';
import 'package:kids_app/core/routes/go_router_refresh_stream.dart';
import 'package:kids_app/features/auth/presentation/pages/login_page.dart';
import 'package:kids_app/features/auth/presentation/pages/register_page.dart';
import '../../features/auth/domain/entities/parent.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/cubit/auth_state.dart';
import '../../features/auth/presentation/pages/add_child_page.dart';
import '../../features/auth/presentation/pages/parental_gate_page.dart';
import '../../features/auth/presentation/pages/splash_screen.dart';
import '../../features/remedial_board/presentation/pages/remedial_board_page.dart';
import '../di/service_locator.dart';

class AppRouter {
  AppRouter._();

  // ── Redirect Logic ──────────────────────────────
  static final _authCubit = sl<AuthCubit>();

  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,

    //  نستمع لتغييرات الـ AuthCubit
    refreshListenable: GoRouterRefreshStream(_authCubit.stream),

    redirect: (context, state) {
      final authState = _authCubit.state;
      final currentPath = state.uri.path;

      if (authState.status == AuthStatus.initial ||
          authState.status == AuthStatus.loading) {
        return null;
      }

      final isAuthenticated =
          authState.status == AuthStatus.success && authState.parent != null;

      final isLoggedOut =
          authState.status == AuthStatus.unauthenticated ||
          authState.status == AuthStatus.failure;

      final publicRoutes = [
        AppRoutes.splash,
        AppRoutes.login,
        AppRoutes.register,
      ];

      final isPublicRoute = publicRoutes.contains(currentPath);

      if (isLoggedOut && !isPublicRoute) return AppRoutes.login;
      if (isLoggedOut && currentPath == AppRoutes.splash)
        return AppRoutes.login;

      //  ما نعمل redirect للـ parentalGate من هون
      // لأن الـ redirect ما بيقدر يمرر extra
      if (isAuthenticated && currentPath == AppRoutes.splash) return null;
      if (isAuthenticated && currentPath == AppRoutes.login) return null;

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        // builder: (context, state) => const SplashScreen(),
        pageBuilder: (context, state) => CustomTransitionPage(
          child: SplashScreen(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        //builder: (context, state) => const LoginPage(),
        pageBuilder: (context, state) => CustomTransitionPage(
          child: LoginPage(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.register,
        name: 'register',
        // builder: (context, state) => const RegisterPage(),
        pageBuilder: (context, state) => CustomTransitionPage(
          child: RegisterPage(),
          transitionsBuilder: _fadeTransition,
        ),
      ),
      GoRoute(
        path: AppRoutes.addChild,
        name: 'add-child',
        // builder: (context, state) {
        //   // نستقبل الـ parentId من الـ extra
        //   final parentId = state.extra as String;
        //   return AddChildPage(parentId: parentId);
        // },
        pageBuilder: (context, state) {
          final parentId = state.extra as String;
          return CustomTransitionPage(
            child: AddChildPage(parentId: parentId),
            transitionsBuilder: _fadeTransition,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.parentalGate,
        name: 'parental-gate',
        pageBuilder: (context, state) {
          final parent = state.extra as Parent;
          return CustomTransitionPage(
            child: ParentalGatePage(parent: parent),
            transitionsBuilder: _fadeTransition,
          );
        },
      ),

      GoRoute(
        path: AppRoutes.remedialBoard,
        name: 'remedial-board',
        pageBuilder: (context, state) {
          final extraData =
              state.extra as ({String childId, String avatarCode});
          return CustomTransitionPage(
            child: RemedialBoardPage(
              childId: extraData.childId,
              avatarCode: extraData.avatarCode,
            ),
            transitionsBuilder: _fadeTransition,
          );
        },
      ),
    ],
  );

  static Widget _fadeTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    const curve = Curves.easeInOut;
    var fadeTween = Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: curve));

    return FadeTransition(opacity: animation.drive(fadeTween), child: child);
  }
}
