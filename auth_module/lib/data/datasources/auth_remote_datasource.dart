import 'package:core/core.dart';
import '../models/session_model.dart';
import '../models/login_request.dart';
import '../constants/api_endpoints.dart';

abstract class AuthRemoteDataSource {
  Future<SessionModel> login(String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final HttpClient client;

  AuthRemoteDataSourceImpl(this.client);

  @override
  Future<SessionModel> login(String email, String password) async {
    final request = LoginRequest(email: email, password: password);

    final response = await client.post<Map<String, dynamic>>(
      ApiEndpoints.login,
      request.toJson(),
    );

    if (response.data == null) {
      throw Exception('Response data is null');
    }

    return SessionModel.fromJson(response.data!);
  }
}
