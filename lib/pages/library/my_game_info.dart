import 'package:flutter/material.dart';
import '../../entities/game.dart';

class MyGameInfo extends StatelessWidget {
  final Game _game;

  const MyGameInfo(this._game, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Card(
        elevation: 3,
        child: Column(
          children: [
            // Image du jeu
            Container(
              margin: const EdgeInsets.fromLTRB(10, 10, 20, 10),
              child: Image.asset(
                _game.image,
                width: 155,
                height: 58,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 155,
                    height: 58,
                    color: Colors.grey[200],
                    child: const Center(
                      child: Icon(
                        Icons.videogame_asset,
                        color: Colors.grey,
                        size: 30,
                      ),
                    ),
                  );
                },
              ),
            ),

            // Titre du jeu
            Text(
              _game.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            // Informations supplémentaires (optionnelles)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Prix
                  Row(
                    children: [
                      const Icon(Icons.attach_money, size: 12, color: Colors.green),
                      const SizedBox(width: 2),
                      Text(
                        "${_game.price} DT",
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  // Séparateur
                  Container(
                    width: 1,
                    height: 12,
                    color: Colors.grey[300],
                  ),

                  // Quantité/Stock
                  Row(
                    children: [
                      const Icon(Icons.inventory, size: 12, color: Colors.blue),
                      const SizedBox(width: 2),
                      Text(
                        "${_game.quantity}",
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}