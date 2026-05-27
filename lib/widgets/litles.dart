import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MainLitleApp extends StatelessWidget {
  const MainLitleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'MagickCore',
      style: GoogleFonts.knewave(
        color: Theme.of(context).colorScheme.onSurface,
        fontSize: 22,
      ),
    );
  }
}

class SignLitle extends StatelessWidget {
  const SignLitle({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Text(
        'Inscrivez-vous',
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontSize: 18,
        ),
      ),
    );
  }
}

class LogLitle extends StatelessWidget {
  const LogLitle({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Text(
        'Connectez-vous',
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontSize: 18,
        ),
      ),
    );
  }
}
