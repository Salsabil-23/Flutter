import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  late String _username;
  late String _email;
  late String _password;
  late int _birthYear;
  late String _address;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final String _baseUrl = "10.0.2.2:9090"; // Même base URL que Signin

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Inscription"),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: Image.asset("assets/images/minecraft.jpg",
                    width: 460, height: 215)),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: TextFormField(
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Username"),
                validator: (String? value) {
                  if(value == null || value.isEmpty || value.length < 5)
                    return "Le nom d'utilisateur doit contenir au moins 5 caractères.";
                  return null;
                },
                onSaved: (String? value) {
                  _username = value!;
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Email"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "L'email ne doit pas être vide";
                  }
                  RegExp regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                  if(!regex.hasMatch(value))
                    return "Veuillez entrer une adresse email valide.";
                  return null;
                },
                onSaved: (value) {
                  _email = value!;
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Mot de passe"),
                validator: (value) {
                  if(value == null || value.isEmpty || value.length < 5)
                    return "Le mot de passe doit contenir au moins 5 caractères.";
                  return null;
                },
                onSaved: (value) {
                  _password = value!;
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: TextFormField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Année de naissance"),
                validator: (value) {
                  if(value == null || value.isEmpty || value.length < 4)
                    return "Veuillez entrer une année de naissance valide.";

                  try {
                    int year = int.parse(value);
                    if(year > 2025)
                      return "Veuillez entrer une année de naissance valide.";
                  } catch (e) {
                    return "Veuillez entrer un nombre valide";
                  }
                  return null;
                },
                onSaved: (value) {
                  _birthYear = int.parse(value!);
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 0, 10, 20),
              child: TextFormField(
                maxLines: 4,
                decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Adresse de facturation"),
                validator: (value) {
                  if(value == null || value.isEmpty || value.length < 20)
                    return "Veuillez entrer une adresse de facturation (au moins 20 caractères).";
                  return null;
                },
                onSaved: (value) {
                  _address = value!;
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  child: const Text("S'inscrire"),
                  onPressed: () {
                    if(_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();

                      // Préparer les données pour l'API
                      Map<String, dynamic> userData = {
                        "username": _username,
                        "email": _email,
                        "password": _password,
                        "birth": _birthYear,
                        "address": _address,
                      };

                      Map<String, String> headers = {
                        "Content-Type": "application/json; charset=UTF-8",
                      };

                      // Appel API pour l'inscription
                      http.post(
                        Uri.http(_baseUrl, "/user/signup"),
                        headers: headers,
                        body: json.encode(userData),
                      ).then((http.Response response) {
                        if (response.statusCode == 200 || response.statusCode == 201) {
                          // Inscription réussie
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: const Text("Succès"),
                                content: const Text("Inscription réussie ! Vous pouvez maintenant vous connecter."),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context); // Fermer l'alerte
                                      Navigator.pop(context); // Retour à la page de connexion
                                    },
                                    child: const Text("OK"),
                                  ),
                                ],
                              );
                            },
                          );
                        } else {
                          // Gestion des erreurs
                          String message = "";
                          if (response.statusCode == 400) {
                            message = "Données invalides. Veuillez vérifier vos informations.";
                          } else if (response.statusCode == 409) {
                            message = "Ce nom d'utilisateur ou email est déjà utilisé.";
                          } else {
                            message = "Une erreur est survenue (Code: ${response.statusCode})";
                          }

                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: const Text("Erreur"),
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
                      }).catchError((error) {
                        // Gestion des erreurs de connexion
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text("Erreur de connexion"),
                              content: const Text("Impossible de se connecter au serveur. Veuillez vérifier votre connexion internet."),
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
                      });
                    }
                  },
                ),
                const SizedBox(
                  width: 20,
                ),
                ElevatedButton(
                  child: const Text("Annuler"),
                  onPressed: () {
                    _formKey.currentState!.reset();
                  },
                )
              ],
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(0, 20, 0, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Déjà un compte ?"),
                  const SizedBox(width: 10),
                  GestureDetector(
                    child: const Text("Se connecter",
                        style: TextStyle(color: Colors.blue)),
                    onTap: () {
                      Navigator.pop(context); // Retour à la page de connexion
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
}