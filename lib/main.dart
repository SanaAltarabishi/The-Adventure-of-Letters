import 'package:flutter/material.dart';
import 'package:kids_app/core/constants/app_texts.dart';
import 'package:kids_app/core/routes/app_router.dart';
import 'core/di/service_locator.dart';
import 'core/session/session_manager.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  runApp(const KinderConnectApp());
}

class KinderConnectApp extends StatefulWidget {
  const KinderConnectApp({super.key});

  @override
  State<KinderConnectApp> createState() => _KinderConnectAppState();
}

class _KinderConnectAppState extends State<KinderConnectApp> {
  @override
  void initState() {
    super.initState();
    sl<SessionManager>().onSessionExpired.listen((_) async {
      await sl<AuthCubit>().handleSessionExpired();
      final context =
          AppRouter.router.routerDelegate.navigatorKey.currentContext;

      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('انتهت الجلسة، الرجاء تسجيل الدخول مجدداً'),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      title: AppTexts.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      locale: const Locale('ar'),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: child!,
          ),
        );
      },
    );
  }
}
