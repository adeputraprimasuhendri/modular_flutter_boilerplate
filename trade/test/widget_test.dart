// This is a basic Flutter widget test for the integrated Trade App.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:core/core.dart';
import 'package:auth_module/auth_module.dart';
import 'package:trade/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Initial route is Login Page', (WidgetTester tester) async {
    // Mock SharedPreferences
    SharedPreferences.setMockInitialValues({});

    // Initialize Core Locator
    if (!locator.isRegistered<CredentialValidator>()) {
      await setupLocator(baseUrl: 'https://api.example.com');
      AuthRegistrar().register(locator);
    }

    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Verify that the Login page is shown.
    expect(find.text('Login'), findsAtLeast(1));
    expect(find.byType(TextField), findsNWidgets(2));
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}
