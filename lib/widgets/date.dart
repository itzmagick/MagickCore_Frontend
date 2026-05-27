import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Optionnel : pour formater proprement la date
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class DateInput extends StatefulWidget {
  const DateInput({super.key});

  @override
  State<DateInput> createState() => _DateInputState();
}

class _DateInputState extends State<DateInput> {
  // Le contrôleur qui va afficher la date dans le champ de texte
  final TextEditingController _dateController = TextEditingController();

  // Fonction pour ouvrir le calendrier Flutter
  Future<void> _selectionnerDate(BuildContext context) async {
    final DateTime? dateSelectionnee = await showDatePicker(
      context: context,
      initialDate: DateTime(
        2008,
      ), // Date de départ affichée (ex: 18 ans en arrière)
      firstDate: DateTime(1930), // Date minimum autorisée
      lastDate: DateTime.now(), // Date maximum autorisée (aujourd'hui)
      // Personnalisation visuelle du calendrier pour matcher avec ton thème sombre
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: Theme.of(context).colorScheme.primary,
              onPrimary: Colors.black,
              surface: Theme.of(context).colorScheme.secondary,
              onSurface: Theme.of(context).colorScheme.onSecondary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (dateSelectionnee != null) {
      setState(() {
        _dateController.text = DateFormat(
          'dd/MM/yyyy',
        ).format(dateSelectionnee);
      });
    }
  }

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _dateController,
      readOnly: true, // 🔒 IMPORTANT : Empêche le clavier de s'ouvrir
      style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
      onTap: () => _selectionnerDate(context),

      decoration: InputDecoration(
        hintText: 'Date de naissance',
        hintStyle: TextStyle(
          fontSize: 17,
          color: Theme.of(context).colorScheme.onSecondary,
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 15,
          horizontal: 15,
        ),

        suffixIcon: Icon(
          FontAwesomeIcons.calendar,
          color: Theme.of(context).colorScheme.onSurface,
          size: 20,
        ),

        border: const OutlineInputBorder(borderSide: BorderSide.none),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onSurface,
            width: 1.1,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onSurface,
            width: 1.1,
          ),
        ),
      ),
    );
  }
}
