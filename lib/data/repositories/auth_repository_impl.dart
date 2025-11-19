import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/notes_local_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final NotesLocalDataSource localDataSource;

  const AuthRepositoryImpl(this.localDataSource);

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      final user = await localDataSource.getUser(email);
      if (user != null && user.password == password) {
        return Right(user);
      }
      return Left(UnauthorizedFailure(message: 'Invalid email or password'));
    } catch (e) {
      return Left(DatabaseFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> register(String email, String password) async {
    try {
      final existingUser = await localDataSource.getUser(email);
      if (existingUser != null) {
        return Left(ValidationFailure(message: 'User already exists'));
      }
      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        password: password,
        createdAt: DateTime.now(),
      );
      final savedUser = await localDataSource.addUser(user);
      return Right(savedUser);
    } catch (e) {
      return Left(DatabaseFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    // For simplicity, logout is just a success, no actual logout logic
    return const Right(null);
  }

  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    // For simplicity, always return false, or check some shared pref
    // But since no shared pref in datasource, return false
    return const Right(false);
  }
}
