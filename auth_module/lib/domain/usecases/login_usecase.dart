import 'package:core/core.dart';
import '../repositories/auth_repository.dart';

class LoginParams {
  final String email;
  final String password;

  LoginParams(this.email, this.password);
}

class LoginUseCase implements UseCase<void, LoginParams> {
  final AuthRepository repo;

  LoginUseCase(this.repo);

  @override
  Future<Result<void>> call(LoginParams params) async {
    try {
      await repo.login(params.email, params.password);
      return const Success(null);
    } catch (e) {
      return FailureResult(UnknownFailure());
    }
  }
}
