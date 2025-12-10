import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class UpdateUser extends StatefulWidget {
  const UpdateUser({super.key});

  @override
  _UpdateUserState createState() => _UpdateUserState();
}

class _UpdateUserState extends State<UpdateUser> {
  late String? _currentPassword;
  late String? _newPassword;
  late String? _address;
  late String _userId = "";
  bool _isLoading = false;

  final GlobalKey<FormState> _keyForm = GlobalKey<FormState>();
  final String _baseUrl = "10.0.2.2:9090";

  @override
  void initState() {
    super.initState();
    _loadUserId();
  }

  // Méthode pour charger l'ID utilisateur depuis le stockage local
  Future<void> _loadUserId() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userId = prefs.getString('userId') ?? "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Paramètres du profil"),
        actions: [
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ),
        ],
      ),
      body: Form(
        key: _keyForm,
        child: ListView(
          children: [
            Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: Image.asset("assets/images/minecraft.jpg",
                    width: 460, height: 215)),

            // Afficher l'ID utilisateur (optionnel, pour débogage)
            if (_userId.isNotEmpty)
              Container(
                margin: const EdgeInsets.fromLTRB(10, 0, 10, 20),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue[100]!),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.person_outline, color: Colors.blue, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "ID: $_userId",
                        style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),

            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: TextFormField(
                obscureText: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Mot de passe actuel",
                  prefixIcon: Icon(Icons.lock_outline),
                ),
                onSaved: (String? value) {
                  _currentPassword = value;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Le mot de passe actuel est requis";
                  } else if (value.length < 5) {
                    return "Le mot de passe doit avoir au moins 5 caractères";
                  } else {
                    return null;
                  }
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: TextFormField(
                obscureText: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Nouveau mot de passe",
                  prefixIcon: Icon(Icons.lock_reset),
                  hintText: "Laissez vide si pas de changement",
                ),
                onSaved: (String? value) {
                  _newPassword = value;
                },
                validator: (value) {
                  if (value != null && value.isNotEmpty && value.length < 5) {
                    return "Le nouveau mot de passe doit avoir au moins 5 caractères";
                  }
                  return null;
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 20),
              child: TextFormField(
                maxLines: 4,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Adresse de facturation",
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
                onSaved: (String? value) {
                  _address = value;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "L'adresse ne doit pas être vide";
                  } else if (value.length < 10) {
                    return "L'adresse doit avoir au moins 10 caractères";
                  } else {
                    return null;
                  }
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 20),
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,
                ),
                child: const Text(
                  "Enregistrer les modifications",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                onPressed: () {
                  if (_keyForm.currentState!.validate()) {
                    _keyForm.currentState!.save();
                    _updateUser();
                  }
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 20),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text(
                  "Annuler",
                  style: TextStyle(fontSize: 16),
                ),
                onPressed: () {
                  _keyForm.currentState!.reset();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _updateUser() async {
    if (_userId.isEmpty) {
      _showErrorDialog("Erreur: ID utilisateur non trouvé. Veuillez vous reconnecter.");
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Préparer les données selon votre API
      Map<String, dynamic> updateData = {
        "password": _currentPassword, // Mot de passe actuel pour vérification
      };

      // Ajouter le nouveau mot de passe seulement s'il est fourni
      if (_newPassword != null && _newPassword!.isNotEmpty) {
        updateData["newPassword"] = _newPassword;
      }

      // Ajouter l'adresse si elle est fournie
      if (_address != null && _address!.isNotEmpty) {
        updateData["address"] = _address;
      }

      Map<String, String> headers = {
        "Content-Type": "application/json; charset=UTF-8",
      };

      // Appel API - PUT pour la mise à jour
      final response = await http.put(
        Uri.http(_baseUrl, "/user/$_userId"),
        headers: headers,
        body: json.encode(updateData),
      );

      setState(() {
        _isLoading = false;
      });

      if (response.statusCode == 200) {
        // Succès
        final Map<String, dynamic> responseData = json.decode(response.body);
        _showSuccessDialog("Profil mis à jour avec succès !");

        // Sauvegarder éventuellement les nouvelles données
        if (_address != null && _address!.isNotEmpty) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('userAddress', _address!);
        }
      } else if (response.statusCode == 400) {
        // Mot de passe incorrect ou données invalides
        _showErrorDialog("Mot de passe actuel incorrect ou données invalides.");
      } else if (response.statusCode == 401) {
        // Non autorisé
        _showErrorDialog("Session expirée. Veuillez vous reconnecter.");
        // Rediriger vers la page de connexion
        Future.delayed(const Duration(seconds: 2), () {
          Navigator.pushReplacementNamed(context, '/signin');
        });
      } else if (response.statusCode == 404) {
        // Utilisateur non trouvé
        _showErrorDialog("Utilisateur non trouvé.");
      } else {
        // Autre erreur
        _showErrorDialog("Erreur lors de la mise à jour (Code: ${response.statusCode})");
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      _showErrorDialog("Erreur de connexion. Vérifiez votre connexion internet.");
    }
  }

  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 8),
              Text("Succès"),
            ],
          ),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Fermer l'alerte
                Navigator.pop(context); // Retour à la page précédente
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.error_outline, color: Colors.red),
              SizedBox(width: 8),
              Text("Erreur"),
            ],
          ),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }
}