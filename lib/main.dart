import 'package:flutter/material.dart';
// Importez vos pages
import 'pages/welcome_page.dart';
import 'pages/RoleSelectionPage.dart';
import 'pages/login_page.dart';
import 'pages/reset_password_page.dart';
import 'pages/verification_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Définition des noms de routes en constantes pour éviter les erreurs
  static const String welcomeRoute = '/';
  static const String userSelectionRoute = '/user-selection';
  static const String loginRoute = '/login';
  static const String resetPasswordRoute = '/reset-password';
  static const String verificationRoute = '/verification';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Nursery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8DC63F)),
        useMaterial3: true,
      ),
      // Point d'entrée : La page avec l'image Smart Nursery
      initialRoute: welcomeRoute,

      routes: {
        welcomeRoute: (context) => const WelcomePage(),
        userSelectionRoute: (context) => const RoleSelectionPage(),
        loginRoute: (context) => const LoginPage(),
        resetPasswordRoute: (context) => const ResetPasswordPage(),
        verificationRoute: (context) => const VerificationPage(),
      },
    );
  }
}