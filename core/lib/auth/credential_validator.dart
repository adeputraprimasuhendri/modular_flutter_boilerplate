abstract class CredentialValidator {
  Future<bool> isLoggedIn();
  Future<String?> getToken();
  Future<String?> refreshToken();
  Future<void> logout();
}
