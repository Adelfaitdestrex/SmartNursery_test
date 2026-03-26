import 'package:flutter/material.dart';
import '../widgets/auth_widgets.dart';

class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(          // ✅ Évite l'overflow
        child: Column(
          children: [
            const GreenWaveHeader(),        // ✅ Vérifie que ce widget existe
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              child: Text(
                "Réinitialiser votre mot de passe",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                children: [
                  const CustomTextField(
                    hint: "Email",
                    icon: Icons.email_outlined,
                  ),
                  const CustomTextField(
                    hint: "Nouveau mot de passe",        // ✅ Hint plus précis
                    icon: Icons.lock_outline,
                    isPassword: true,
                  ),
                  const CustomTextField(
                    hint: "Confirmer votre mot de passe",
                    icon: Icons.check_circle_outline,
                    isPassword: true,
                  ),
                  const SizedBox(height: 40),
                  PrimaryButton(
                    text: "Suivant", // ou "Réinitialiser"
                    onPressed: () {
                      Navigator.pushNamed(context, '/verification');
                    },
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}