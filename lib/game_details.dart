import 'package:flutter/material.dart';

class GameDetails extends StatelessWidget {
  const GameDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    title: 'Game Details',
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue, // Choisis ta couleur ici
          title: const Text(
            'Devil May Cry 5',
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Column(
          children: [
            const SizedBox(height: 20),
            Image.asset(
              'assets/images/dmc5.jpg',
              width: 400,
              height: 200,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.error, size: 100, color: Colors.red);
              },
            ),
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: const
              Text(
                "Lorsqu'une mystérieuse invasion démoniaque menace l'humanité,"
                    "le chasseur de démons légendaire Dante répond à l'appel."
                    "Armé de son arsenal redoutable et de ses compétences inégalées, "
                    "il se lance dans une quête épique pour sauver le monde des forces obscures."
                    "Préparez-vous à une aventure palpitante remplie d'action intense,"
                    "de combats spectaculaires et de révélations surprenantes dans Devil May Cry 5.",
                textAlign: TextAlign.start,
                textScaleFactor: 1.1,
              ),
            ),

            const SizedBox(height: 40),
            Text("200 TND", textScaleFactor: 3,),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // Logique d'inscription
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // Couleur de fond
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero, // Coins carrés
                ),
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min, // Pour que le bouton s'adapte au contenu
                children: const [
                  Icon(Icons.shopping_basket_sharp, color: Colors.white, size: 24),
                  SizedBox(width: 8), // Espacement entre icône et texte
                  Text("Acheter", style: TextStyle(color: Colors.white), textScaleFactor: 2,),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
