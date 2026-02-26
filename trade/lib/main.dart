import 'package:flutter/material.dart';
import 'package:core/core.dart';
import 'package:auth_module/auth_module.dart';
import 'package:screener_module/screener_module.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:design_system/design_system.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Core Locator
  await setupLocator(baseUrl: 'https://api.andalasian.com');

  // Register Auth Module in GetIt (if it still uses GetIt)
  AuthRegistrar().register(locator);

  runApp(ModularApp(module: AppModule(), child: const MyApp()));
}

class AppModule extends Module {
  @override
  void binds(Injector i) {
    // screener_module binds are already handled in ScreenerModule
  }

  @override
  void routes(RouteManager r) {
    // Auth routes (Manually added since auth_module doesn't use Modular yet)
    AuthRoutes.routes.forEach((key, builder) {
      r.child(key, child: (context) => builder(context));
    });

    // Screener module
    r.module('/screener', module: ScreenerModule());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Trade App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: Modular.routerConfig,
      debugShowCheckedModeBanner: false,
    );
  }
}
