import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/animated_fade_scale.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/constants/app_texts.dart';
import '../widgets/validation_utils.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/animated_logo.dart';
import '../widgets/auth_flow.dart';
import '../widgets/login_widget/login_card.dart';

//
// POST /api/login/ -> token, parent_name, children_list
// payload: email, password
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<AuthCubit>(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    return value.validateEmail(AppTexts.emailRequired);
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppTexts.passwordRequired;
    }
    return null;
  }

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().loginParent(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state.status == AuthStatus.success && state.parent != null) {
                final destination = resolveAuthEntryDestination(state.parent!);
                switch (destination) {
                  case AuthEntryDestination.addChild:
                    context.go(AppRoutes.addChild, extra: state.parent!.id);

                  case AuthEntryDestination.parentalGate:
                    context.go(AppRoutes.parentalGate, extra: state.parent!);
                }
              } else if (state.status == AuthStatus.failure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.errorMessage ?? 'حدث خطأ')),
                );
              }
            },
            builder: (context, state) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 36,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const AnimatedFadeScale(child: AnimatedLogo()),
                      const SizedBox(height: 24),
                      AnimatedFadeScale(
                        delay: const Duration(milliseconds: 120),
                        child: LoginCard(
                          emailController: _emailController,
                          passwordController: _passwordController,
                          isPasswordVisible: _isPasswordVisible,
                          onPasswordVisibilityChanged: () {
                            setState(
                              () => _isPasswordVisible = !_isPasswordVisible,
                            );
                          },
                          validateEmail: _validateEmail,
                          validatePassword: _validatePassword,
                          onSubmit: () => _submit(context),
                          isLoading: state.isLoading,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
