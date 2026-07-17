import 'package:equatable/equatable.dart';
import '../../domain/entities/child.dart';
import '../../domain/entities/parent.dart';

enum AuthStatus { initial, loading, success, failure, unauthenticated }

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthStatus.initial,
    this.parent,
    this.lastCreatedChild,
    this.errorMessage,
  });

  final AuthStatus status;
  final Parent? parent;
  final Child? lastCreatedChild;
  final String? errorMessage;

  bool get isLoading => status == AuthStatus.loading;

  AuthState copyWith({
    AuthStatus? status,
    Parent? parent,
    Child? lastCreatedChild,
    String? errorMessage,
  }) {
    return AuthState(
      status: status ?? this.status,
      parent: parent ?? this.parent,
      lastCreatedChild: lastCreatedChild ?? this.lastCreatedChild,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, parent, lastCreatedChild, errorMessage];
}
