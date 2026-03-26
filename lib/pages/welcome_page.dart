import 'package:flutter/material.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // On utilise un Stack pour mettre l'image derrière le reste
      body: Stack(
        children: [
          // 1. L'image de fond
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                // ATTENTION : vérifie bien le nom exact (welcome.jpg ou welcome.png ?)
                image: AssetImage('assets/images/welcome.jpg'),
                fit: BoxFit.cover, // Pour que l'image remplisse tout l'écran
              ),
            ),
          ),

          // 2. Le contenu par-dessus (Bouton, texte, etc.)
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Ton bouton "Se connecter" en bas
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context,'/user-selection');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8CC63F),
                        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      child: const Text("se connecter", style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}