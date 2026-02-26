import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/auth_service_impl.dart';
import '../auth/credential_validator.dart';
import '../network/dio_client.dart';
import '../network/http_client.dart';
import '../network/web_socket_client.dart';
import '../network/web_socket_client_impl.dart';
import '../network/interceptors/auth_interceptor.dart';
import '../network/interceptors/logging_interceptor.dart';
import '../routing/auth_guard.dart';
import '../storage/token_storage.dart';

final locator = GetIt.instance;

Future<void> setupLocator({required String baseUrl}) async {
  // External
  locator.registerLazySingleton(() => const FlutterSecureStorage());
  final sharedPreferences = await SharedPreferences.getInstance();
  locator.registerSingleton(sharedPreferences);
  locator.registerLazySingleton(() => Logger());

  // Storage
  locator.registerLazySingleton<TokenStorage>(
    () => SecureTokenStorage(locator()),
  );

  // Auth
  locator.registerLazySingleton<CredentialValidator>(
    () => AuthServiceImpl(locator()),
  );
  locator.registerLazySingleton(() => AuthGuard(locator()));

  // Network
  locator.registerLazySingleton(() => AuthInterceptor(locator()));
  locator.registerLazySingleton(() => LoggingInterceptor(locator()));

  locator.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Content-Type': 'application/json'},
      ),
    );
    dio.interceptors.addAll([
      locator<AuthInterceptor>(),
      locator<LoggingInterceptor>(),
    ]);
    return dio;
  });

  locator.registerLazySingleton<HttpClient>(() => DioClient(locator()));

  locator.registerLazySingleton<WebSocketClient>(
    () => WebSocketClientImpl(locator()),
  );
}
