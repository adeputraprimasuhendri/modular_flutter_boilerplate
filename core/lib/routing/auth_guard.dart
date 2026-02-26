import 'package:flutter/material.dart';
import '../auth/credential_validator.dart';
import 'route_guard.dart';

class AuthGuard implements RouteGuard {
  final CredentialValidator _validator;

  AuthGuard(this._validator);

  @override
  Future<bool> canActivate(BuildContext context) async {
    return _validator.isLoggedIn();
  }
}
