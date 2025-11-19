import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("S'authentifier"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
            child: Image.asset(
              "assets/images/minecraft.jpg",
              width: 460,
              height: 215,
            ),
          ),
          const SizedBox(height: 50),

          // Username
          Container(
            margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
            child: const TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Username",
              ),
            ),
          ),

          // Mot de passe
          Container(
            margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
            child: const TextField(
              obscureText: true, // pour cacher le mot de passe
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Mot de passe",
              ),
            ),
          ),

          // Boutons
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,     // Couleur bouton
                  foregroundColor: Colors.white,    // Couleur du texte
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero, // <-- RECTANGULAIRE
                  ),
                ),
                child: const Text("S'authentifier"),
                onPressed: () {},
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,    // Couleur du bouton
                  foregroundColor: Colors.white,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero, // <-- RECTANGULAIRE
                  ),
                ),
                child: const Text("Créer un compte"),
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 50),

          // Mot de passe oublié centré
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Mot de passe oublié ? ",
                  style: TextStyle(color: Colors.black),
                ),
                GestureDetector(
                  onTap: () {
                    // Action quand on clique sur "Cliquez ici"
                  },
                  child: const Text(
                    "Cliquez ici",
                    style: TextStyle(
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}