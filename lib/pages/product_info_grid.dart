import 'package:flutter/material.dart';
import '../entities/game.dart';

class ProductInfoGrid extends StatelessWidget {
  final Game game;

  const ProductInfoGrid(this.game, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Column(
        children: [
          Expanded(
            child: Image.asset(
              game.image,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  game.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 3),
              ],
            ),
          )
        ],
      ),
    );
  }
}
