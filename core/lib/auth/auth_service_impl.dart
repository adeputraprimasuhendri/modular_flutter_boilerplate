import '../../storage/token_storage.dart';
import 'credential_validator.dart';

class AuthServiceImpl implements CredentialValidator {
  final TokenStorage _tokenStorage;

  AuthServiceImpl(this._tokenStorage);

  @override
  Future<bool> isLoggedIn() async {
    final token = await _tokenStorage.accessToken;
    return token != null && token.isNotEmpty;
  }

  @override
  Future<String?> getToken() => _tokenStorage.accessToken;

  @override
  Future<String?> refreshToken() => _tokenStorage.refreshToken;

  @override
  Future<void> logout() => _tokenStorage.clear();
}
