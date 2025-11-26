import 'package:flutter/material.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _newPwd = TextEditingController();
  final TextEditingController _confirmPwd = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Réinitialiser le mot de passe"),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 30),
            child: Image.asset(
              "assets/images/minecraft.jpg",
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _newPwd,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Nouveau mot de passe",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Veuillez saisir un mot de passe";
                    } else if (value.length < 6) {
                      return "Le mot de passe doit contenir au moins 6 caractères";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),



                // Bouton submit
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,     // Couleur bouton
                    foregroundColor: Colors.white,    // Couleur du texte
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero, // <-- RECTANGULAIRE
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Mot de passe réinitialisé avec succès !"),
                        ),
                      );
                    }
                  },
                  child: const Text("Réinitialiser"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}