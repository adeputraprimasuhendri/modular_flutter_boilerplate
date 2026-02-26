import '../../domain/entities/session.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Session> login(String email, String password) async {
    return await remoteDataSource.login(email, password);
  }

  @override
  Future<void> logout() async {
    // Implement logout logic if needed
  }

  @override
  Future<Session?> getSession() async {
    // Implement getSession logic if needed
    return null;
  }

  @override
  Future<Session> refresh() async {
    // Implement refresh logic if needed
    throw UnimplementedError();
  }
}
