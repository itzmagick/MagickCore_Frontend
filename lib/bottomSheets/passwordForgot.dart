import 'package:flutter/material.dart';
import 'package:magickcore/main.dart';
import 'package:magickcore/widgets/buttons.dart';
import 'package:magickcore/widgets/inputs.dart';

class PaswordForgotSheet extends StatelessWidget {
  const PaswordForgotSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsGeometry.symmetric(horizontal: 10),
      child: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            Container(
              height: 5,
              width: 40,
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).extension<CoreColorsPersonalizer>()!.shadows,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 15),
            const Text('Entrez le code reçu sur votre adresse'),
            const SizedBox(height: 15),
            const InputTextField(
              hint: 'Entrez le code reçu',
              label: "Code de confirmation",
            ),
            const SizedBox(height: 24),
            MainButton(texte: 'Envoyer', action: () => {}),
          ],
        ),
      ),
    );
  }
}
