import 'package:flutter/material.dart';
import 'package:magickcore/widgets/buttons.dart';
import 'package:magickcore/widgets/date.dart';
import 'package:magickcore/widgets/litles.dart';

class BirthdayDate extends StatefulWidget {
  const BirthdayDate({super.key});

  @override
  State<BirthdayDate> createState() => _BirthdayDateState();
}

class _BirthdayDateState extends State<BirthdayDate> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const MainLitleApp(),
      ),

      body: Padding(
        padding: const EdgeInsetsGeometry.symmetric(
          horizontal: 10,
          vertical: 10,
        ),

        child: Column(
          children: [
            const DateInput(),

            const SizedBox(height: 5),

            const Align(
              alignment: AlignmentGeometry.topLeft,
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 11),
                child: Text(
                  'Zone reservée aux plus de 18 ans (Date de naissance)',
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ),

            const SizedBox(height: 70),

            MainButton(texte: 'Suivant', action: () => {}),

            const SizedBox(height: 350),

            Center(
              child: Container(
                child: Column(
                  children: [
                    InkWell(
                      onTap: () => {},
                      child: Text(
                        "Conditions d'utilisations",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ),

                    const SizedBox(height: 5),

                    InkWell(
                      onTap: () => {},
                      child: Text(
                        "Politique de confidentialité",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
