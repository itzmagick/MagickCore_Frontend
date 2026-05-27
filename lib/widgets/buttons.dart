import 'package:flutter/material.dart';

class MonBoutonMagick extends StatelessWidget {
  final String texte; // Le texte à afficher sur le bouton
  final VoidCallback action; // La fonction à exécuter au clic

  // Le constructeur : il permet de recevoir le texte et l'action
  const MonBoutonMagick({super.key, required this.texte, required this.action});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red, // Ta couleur de marque
        foregroundColor: Colors.white, // Couleur du texte
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10), // Bords arrondis
        ),
      ),
      onPressed: action, // On branche l'action reçue
      child: Text(
        texte, // On affiche le texte reçu
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}

// DEUXIÈME CLASSE
class BoutonInscription extends StatelessWidget {
  final VoidCallback action;
  const BoutonInscription({super.key, required this.action});

  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: action, child: const Text("Créer un compte"));
  }
}

class MainButton extends StatelessWidget {
  final String texte;
  final VoidCallback action;
  const MainButton({super.key, required this.texte, required this.action});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 75),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      onPressed: action,
      child: Text(
        texte,
        style: TextStyle(
          fontSize: 18,
          color: Theme.of(context).colorScheme.onPrimary,
        ),
      ),
    );
  }
}
