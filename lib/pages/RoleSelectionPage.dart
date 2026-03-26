import 'package:flutter/material.dart';
import '../widgets/auth_widgets.dart';
import '../widgets/Rolecard.dart';
import 'login_page.dart'; // Assure-toi que le chemin est correct

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Header avec la Vague et l'image de l'enfant
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                const GreenWaveHeader(height: 250),
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
                  ),
                  child: const CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage('assets/images/enfant_tablette.png'),
                  ),
                ),
                // Bouton Retour corrigé
                Positioned(
                  top: 40,
                  left: 10,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              "Des classes plus\nharmonieuses",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A4A4A),
              ),
            ),

            const SizedBox(height: 30),

            // 3. Liste des rôles avec navigation vers Login
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  RoleCard(
                    label: "je suis un parent",
                    color: const Color(0xFF64B5F6),
                    icon: Icons.family_restroom,
                    onTap: () => Navigator.pushNamed(context, '/login'),
                  ),
                  RoleCard(
                    label: "je suis un.e enseignant.e",
                    color: const Color(0xFFFFB74D),
                    icon: Icons.school,
                    onTap: () => Navigator.pushNamed(context, '/login'),
                  ),
                  RoleCard(
                    label: "je suis un membre de la direction",
                    color: const Color(0xFF81C784),
                    icon: Icons.admin_panel_settings,
                    onTap: () => Navigator.pushNamed(context, '/login'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 4. Lien vers session
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, '/login'),
                child: const Text(
                  "Déjà un compte ? Ouvrir une session",
                  style: TextStyle(color: Color(0xFF8CC63F), fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}