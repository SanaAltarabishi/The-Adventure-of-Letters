import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/app_background.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;

    await sl<AuthCubit>().checkSession();

    final authState = sl<AuthCubit>().state;

    if (!mounted) return;

    if (authState.status == AuthStatus.success && authState.parent != null) {
      //  هون منمرر الـ parent كـ extra
      context.go(AppRoutes.parentalGate, extra: authState.parent);
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: AppBackground(child: Container()));
  }
}
