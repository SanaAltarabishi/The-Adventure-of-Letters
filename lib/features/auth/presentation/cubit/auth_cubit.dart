import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/session/session_manager.dart';
import '../../domain/entities/parent.dart';
import '../../domain/usecases/create_child_usecase.dart';
import '../../domain/usecases/login_parent_usecase.dart';
import '../../domain/usecases/register_parent_usecase.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required this._registerParentUseCase,
    required this._loginParentUseCase,
    required this._createChildUseCase,
    required this._sessionManager,
  }) : super(const AuthState());

  final RegisterParentUseCase _registerParentUseCase;
  final LoginParentUseCase _loginParentUseCase;
  final CreateChildUseCase _createChildUseCase;
  final SessionManager _sessionManager;

  // ── Register ──────────────────────────────────
  Future<void> registerParent({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading));

    final result = await _registerParentUseCase(
      // email: email,
      // password: password,
      RegisterParms(email: email, password: password),
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (parent) =>
          emit(state.copyWith(status: AuthStatus.success, parent: parent)),
    );
  }

  // ── Login ─────────────────────────────────────
  Future<void> loginParent({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading));

    final result = await _loginParentUseCase(
      LoginParams(email: email, password: password),
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (parent) =>
          emit(state.copyWith(status: AuthStatus.success, parent: parent)),
    );
  }

  // ── Create Child ──────────────────────────────
  Future<void> createChild({
    required String name,
    required int age,
    required String avatarCode,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading));

    final result = await _createChildUseCase(
      // name: name,
      // age: age,
      // avatarCode: avatarCode,
      CreateChildParams(name: name, age: age, avatarCode: avatarCode),
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (child) {
        //  تحديث الـ parent بالطفل الجديد
        final updatedParent = state.parent != null
            ? Parent(
                id: state.parent!.id,
                token: state.parent!.token,
                children: [...state.parent!.children, child],
              )
            : null;

        emit(
          state.copyWith(
            status: AuthStatus.success,
            lastCreatedChild: child,
            parent: updatedParent,
          ),
        );
      },
    );
  }

  // ── Session ───────────────────────────────────
  bool get isLoggedIn => _sessionManager.isLoggedIn;

  Future<void> logout() async {
    await _sessionManager.clearSession();
    emit(const AuthState()); // reset كامل
  }

  // ── Session Expired من الـ DioClient ──────────
  Future<void> handleSessionExpired() async {
    await _sessionManager.clearSession();

    emit(
      const AuthState(
        status: AuthStatus.unauthenticated,
        errorMessage: 'Session expired',
      ),
    );
  }

  //_________________________________________
  Future<void> checkSession() async {
    if (!_sessionManager.isLoggedIn) {
      emit(const AuthState(status: AuthStatus.unauthenticated));
      return;
    }

    final savedParent = _sessionManager.getSavedParent();
    if (savedParent == null) {
      emit(const AuthState(status: AuthStatus.unauthenticated));
      return;
    }

    emit(AuthState(status: AuthStatus.success, parent: savedParent));
  }
}
