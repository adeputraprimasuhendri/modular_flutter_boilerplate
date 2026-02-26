import 'package:core/core.dart';
import 'presentation/pages/login_page.dart';

class AuthRoutes {
  static const String root = '/';
  static const String login = '/login';
  static const String register = '/register';

  static AppRoutes get routes => {
    root: (context) => const LoginPage(),
    login: (context) => const LoginPage(),
    // register: (context) => const RegisterPage(),
  };
}
