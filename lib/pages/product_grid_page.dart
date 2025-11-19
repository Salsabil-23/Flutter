import 'package:flutter/material.dart';
import '../entities/game.dart';
import 'product_info_grid.dart';

class ProductGridPage extends StatelessWidget {
  final List<Game> games;

  const ProductGridPage({super.key, required this.games});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Library"), backgroundColor: Colors.blue,foregroundColor: Colors.white,),
      body: GridView(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.5,
        ),
        children: games
            .map((game) => ProductInfoGrid(game))
            .toList(),
      ),
    );
  }
}
