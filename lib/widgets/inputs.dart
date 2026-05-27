import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:magickcore/main.dart';

class EmailInput extends StatelessWidget {
  const EmailInput({super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w400),
      decoration: InputDecoration(
        hintText: 'Entrez votre mail',
        hintStyle: const TextStyle(fontSize: 17),
        labelText: 'Email',
        labelStyle: const TextStyle(fontSize: 17),
        contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        floatingLabelBehavior: FloatingLabelBehavior.never,
        // prefixIcon: Icon(Icons.email), Icône au début
        filled: false, // Activer ou des activer la couleur du fond sur le champ
        // fillColor: Colors.grey[200], personalization couleur si filled est true
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onSecondary,
            width: 1.1,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide(
            color: Theme.of(
              context,
            ).extension<CoreColorsPersonalizer>()!.roseLight,
            width: 2,
          ),
        ),
      ),
    );
  }
}

class PasswordInput extends StatefulWidget {
  final String hint;
  final String label;

  const PasswordInput({super.key, required this.hint, required this.label});

  @override
  State<PasswordInput> createState() => _PasswordInputState();
}

class _PasswordInputState extends State<PasswordInput> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autocorrect: false,
      obscureText: _obscureText,
      style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 17),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: const TextStyle(fontSize: 17),
        labelStyle: const TextStyle(fontSize: 17),
        labelText: widget.label,
        floatingLabelBehavior: FloatingLabelBehavior.never,
        filled: false,
        contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onSecondary,
            width: 1.1,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide(
            color: Theme.of(
              context,
            ).extension<CoreColorsPersonalizer>()!.roseLight,
            width: 2,
          ),
        ),

        suffixIcon: IconButton(
          iconSize: 15,
          icon: Icon(
            _obscureText ? FontAwesomeIcons.eyeSlash : FontAwesomeIcons.eye,
            color: Theme.of(
              context,
            ).extension<CoreColorsPersonalizer>()!.shadows,
          ),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
        ),
      ),
    );
  }
}

class InputTextField extends StatelessWidget {
  final String hint;
  final String label;

  const InputTextField({super.key, required this.hint, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w400),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 17),
        labelText: label,
        labelStyle: const TextStyle(fontSize: 17),
        contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        floatingLabelBehavior: FloatingLabelBehavior.never,
        // prefixIcon: Icon(Icons.email), Icône au début
        filled: false, // Activer ou des activer la couleur du fond sur le champ
        // fillColor: Colors.grey[200], personalization couleur si filled est true
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.onSecondary,
            width: 1.1,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: BorderSide(
            color: Theme.of(
              context,
            ).extension<CoreColorsPersonalizer>()!.roseLight,
            width: 2,
          ),
        ),
      ),
    );
  }
}
