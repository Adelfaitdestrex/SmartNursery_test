import 'package:flutter/material.dart';
import '../widgets/auth_widgets.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                const GreenWaveHeader(height: 250),
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: const CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 60, color: Colors.grey),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text("Se connecter", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
              child: Column(
                children: [
                  const CustomTextField(hint: "Email", icon: Icons.email_outlined),
                  const CustomTextField(hint: "Mot de passe", icon: Icons.lock_outline, isPassword: true),
                  Align(
                    alignment: Alignment.centerRight,
                    child:TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/reset-password');
                      },
                      child: const Text("Mot de passe oublié ?"),
                    ),
                  ),
                  const Text("Ou", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 15),
                  PrimaryButton(text: "Se connecter", onPressed: () {}),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _socialIcon(Icons.facebook, Colors.blue),
                      const SizedBox(width: 15),
                      _socialIcon(Icons.g_mobiledata, Colors.red),
                      const SizedBox(width: 15),
                      _socialIcon(Icons.link, Colors.blueAccent),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text("Vous n'avez pas de compte ? Inscrivez-vous", style: TextStyle(color: Colors.green, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _socialIcon(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade300)),
      child: Icon(icon, color: color, size: 28),
    );
  }
}