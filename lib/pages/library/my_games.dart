import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../entities/game.dart';
import 'my_game_info.dart';

class MyGames extends StatefulWidget {
  const MyGames({super.key});

  @override
  State<MyGames> createState() => _MyGamesState();
}

class _MyGamesState extends State<MyGames> {
  final List<Game> _games = [];
  bool _isLoading = true;
  String _errorMessage = '';
  String _baseUrl = "10.0.2.2:9090";

  @override
  void initState() {
    super.initState();
    _fetchUserGames();
  }

  Future<void> _fetchUserGames() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      // Récupérer l'ID utilisateur depuis SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      final String? userId = prefs.getString('userId');

      if (userId == null || userId.isEmpty) {
        setState(() {
          _isLoading = false;
          _errorMessage = "Utilisateur non connecté. Veuillez vous reconnecter.";
        });
        return;
      }

      // Appel API pour récupérer les jeux de l'utilisateur
      final response = await http.get(
        Uri.http(_baseUrl, "/library/$userId"),
        headers: {
          "Content-Type": "application/json; charset=UTF-8",
        },
      );

      if (response.statusCode == 200) {
        // Parse la réponse JSON
        final List<dynamic> responseData = json.decode(response.body);
        final List<Game> fetchedGames = [];

        // Convertir chaque jeu JSON en objet Game selon votre structure
        for (var gameData in responseData) {
          // Vérifier que le jeu existe dans la bibliothèque de l'utilisateur
          final bool isOwned = await _verifyGameOwnership(userId, gameData['_id'] ?? gameData['id']);

          if (isOwned) {
            // Créer l'objet Game selon votre constructeur
            // Assurez-vous que les types correspondent (price: int, quantity: int)
            fetchedGames.add(Game(
              gameData['title'] ?? 'Sans titre',
              gameData['description'] ?? 'Pas de description',
              gameData['image'] ?? gameData['imageUrl'] ?? 'assets/images/default.jpg',
              (gameData['price'] is int) ? gameData['price'] : (gameData['price'] as num).toInt(),
              (gameData['quantity'] is int) ? gameData['quantity'] :
              (gameData['downloads'] is int) ? gameData['downloads'] : 0,
            ));
          }
        }

        setState(() {
          _games.clear();
          _games.addAll(fetchedGames);
          _isLoading = false;
        });
      } else if (response.statusCode == 404) {
        setState(() {
          _isLoading = false;
          _errorMessage = "Aucun jeu trouvé dans votre bibliothèque.";
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = "Erreur lors du chargement des jeux (Code: ${response.statusCode})";
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = "Erreur de connexion. Vérifiez votre connexion internet.";
      });
      print("Erreur: $e");
    }
  }

  Future<bool> _verifyGameOwnership(String userId, String gameId) async {
    try {
      if (gameId.isEmpty) return false;

      // Appel API pour vérifier la propriété du jeu
      final response = await http.get(
        Uri.http(_baseUrl, "/library/$userId/$gameId"),
        headers: {
          "Content-Type": "application/json; charset=UTF-8",
        },
      );

      if (response.statusCode == 200) {
        // Si le jeu appartient à l'utilisateur
        final Map<String, dynamic> data = json.decode(response.body);

        // Différentes clés possibles selon votre API
        return data['owned'] == true ||
            data['inLibrary'] == true ||
            data['isOwned'] == true ||
            (data['userId'] == userId); // Si l'API retourne l'ID utilisateur
      }
      return false;
    } catch (e) {
      print("Erreur vérification propriété: $e");
      return false;
    }
  }

  void _refreshGames() {
    _fetchUserGames();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 50, color: Colors.red),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                _errorMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.red),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _refreshGames,
              child: const Text("Réessayer"),
            ),
          ],
        ),
      );
    }

    if (_games.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.videogame_asset_outlined, size: 50, color: Colors.grey),
            const SizedBox(height: 20),
            const Text(
              "Votre bibliothèque est vide",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            const Text(
              "Achetez des jeux pour les voir apparaître ici",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Naviguer vers la page d'achat de jeux
                // Navigator.pushNamed(context, '/store');
              },
              child: const Text("Voir le magasin"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _refreshGames,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[200],
                foregroundColor: Colors.black,
              ),
              child: const Text("Rafraîchir"),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _fetchUserGames,
      child: GridView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: _games.length,
        itemBuilder: (BuildContext context, int index) {
          return MyGameInfo(_games[index]);
        },
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 0.7, // Ajusté pour votre structure Game
        ),
      ),
    );
  }
}