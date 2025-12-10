import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  _ResetPasswordState createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  late String? _username;
  late String? _newPassword;
  bool _isLoading = false;

  final GlobalKey<FormState> _keyForm = GlobalKey<FormState>();
  final String _baseUrl = "10.0.2.2:9090";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Réinitialiser le mot de passe"),
      ),
      body: Form(
        key: _keyForm,
        child: ListView(
          children: [
            Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Image.asset("assets/images/minecraft.jpg", width: 460, height: 215)),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 50, 10, 10),
              child: TextFormField(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Username",
                  prefixIcon: Icon(Icons.person),
                ),
                onSaved: (String? value) {
                  _username = value;
                },
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return "Le username ne doit pas être vide";
                  } else if (value.length < 5) {
                    return "Le username doit avoir au moins 5 caractères";
                  } else {
                    return null;
                  }
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: TextFormField(
                obscureText: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Nouveau mot de passe",
                  prefixIcon: Icon(Icons.lock),
                ),
                onSaved: (String? value) {
                  _newPassword = value;
                },
                validator: (String? value) {
                  if (value == null || value.isEmpty) {
                    return "Le nouveau mot de passe ne doit pas être vide";
                  } else if (value.length < 5) {
                    return "Le mot de passe doit avoir au moins 5 caractères";
                  } else {
                    return null;
                  }
                },
              ),
            ),
            Container(
                margin: const EdgeInsets.fromLTRB(10, 20, 10, 0),
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    "Réinitialiser le mot de passe",
                    style: TextStyle(fontSize: 16),
                  ),
                  onPressed: () {
                    if (_keyForm.currentState!.validate()) {
                      _keyForm.currentState!.save();
                      _resetPassword();
                    }
                  },
                )),
            // Lien pour retourner à la connexion
            Container(
              margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Retour à la page de connexion"),
                  const SizedBox(width: 10),
                  GestureDetector(
                    child: const Text("Cliquez ici",
                        style: TextStyle(color: Colors.blue)),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  void _resetPassword() async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Selon votre URL localhost:9090/user/pwd/monem
      // Je suppose que "monem" doit être remplacé par le nom d'utilisateur
      // et qu'il faut envoyer le nouveau mot de passe

      Map<String, dynamic> resetData = {
        "username": _username,
        "newPassword": _newPassword,
      };

      Map<String, String> headers = {
        "Content-Type": "application/json; charset=UTF-8",
      };

      // Option 1: Si votre API attend un paramètre dans l'URL
      final response = await http.put(
        Uri.http(_baseUrl, "/user/pwd/$_username"),
        headers: headers,
        body: json.encode(resetData),
      );

      // Option 2: Si votre API attend simplement dans le body
      // final response = await http.post(
      //   Uri.http(_baseUrl, "/user/pwd/reset"),
      //   headers: headers,
      //   body: json.encode(resetData),
      // );

      setState(() {
        _isLoading = false;
      });

      if (response.statusCode == 200) {
        // Succès
        _showSuccessDialog();
      } else if (response.statusCode == 404) {
        // Utilisateur non trouvé
        _showErrorDialog("Utilisateur non trouvé. Vérifiez le nom d'utilisateur.");
      } else if (response.statusCode == 400) {
        // Données invalides
        _showErrorDialog("Données invalides. Vérifiez vos informations.");
      } else {
        // Autre erreur
        _showErrorDialog("Une erreur est survenue (Code: ${response.statusCode})");
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      _showErrorDialog("Erreur de connexion. Vérifiez votre connexion internet.");
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Succès", style: TextStyle(color: Colors.green)),
          content: const Text("Votre mot de passe a été réinitialisé avec succès."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Fermer l'alerte
                Navigator.pop(context); // Retour à la page de connexion
              },
              child: const Text("Se connecter"),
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
          title: const Text("Erreur", style: TextStyle(color: Colors.red)),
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