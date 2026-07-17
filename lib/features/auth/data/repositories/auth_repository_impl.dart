import 'package:dartz/dartz.dart';
import '../../../../core/error/exception_mapper.dart';
import '../../../../core/error/failure.dart';
import '../../../../core/session/session_manager.dart';
import '../../domain/entities/child.dart';
import '../../domain/entities/parent.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this._authDataSource,
    required this._sessionManager,
  });

  final AuthDataSource _authDataSource;
  final SessionManager _sessionManager;
  //register :
  //__________________________________________________________
  @override
  Future<Either<Failure, Parent>> registerParent({
    required String email,
    required String password,
  }) async {
    try {
      final parent = await _authDataSource.register(
        email: email,
        password: password,
      );
      await _sessionManager.saveSession(
        token: parent.token,
        parentId: parent.id,
        parent: parent,
      );
      return Right(parent);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }

  //login :
  //__________________________________________________________
  @override
  Future<Either<Failure, Parent>> loginParent({
    required String email,
    required String password,
  }) async {
    try {
      final parent = await _authDataSource.login(
        email: email,
        password: password,
      );
      await _sessionManager.saveSession(
        token: parent.token,
        parentId: parent.id,
        parent: parent,
      );
      return Right(parent);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }

  //create child :
  //__________________________________________________________
  @override
  Future<Either<Failure, Child>> createChild({
    required String name,
    required int age,
    required String avatarCode,
  }) async {
    try {
      final child = await _authDataSource.createChild(
        name: name,
        age: age,
        avatarCode: avatarCode,
      );
      return Right(child);
    } catch (e) {
      return Left(mapExceptionToFailure(e));
    }
  }

  // Failure _mapToFailure(Object e) {
  //   if (e is SessionExpiredException) return const SessionExpiredFailure();
  //   if (e is NetworkException) return NetworkFailure(e.message);
  //   if (e is ServerException) return ServerFailure(e.message);
  //   return const UnexpectedFailure();
  // }
}
