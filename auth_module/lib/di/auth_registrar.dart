import 'package:core/core.dart';
import 'package:get_it/get_it.dart';
import '../data/datasources/auth_remote_datasource.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/usecases/login_usecase.dart';

class AuthRegistrar extends ModuleRegistrar {
  @override
  void register(GetIt locator) {
    // Data Sources
    locator.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(locator()),
    );

    // Repositories
    locator.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(locator()),
    );

    // Use Cases
    locator.registerLazySingleton(() => LoginUseCase(locator()));
  }
}
