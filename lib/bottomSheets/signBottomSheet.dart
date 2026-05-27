import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:magickcore/main.dart';

void SignInBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
    ),
    builder: (BuildContext context) {
      return SizedBox(
        height: 130,
        child: Column(
          children: [
            const SizedBox(height: 15),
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
            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Column(
                children: [
                  const Text("Inscrivez-vous", style: TextStyle()),
                  const SizedBox(height: 13),
                  InkWell(
                    onTap: () => {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            FontAwesomeIcons.google,
                            color: Theme.of(context).colorScheme.surface,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Continuer avec Google',
                            style: TextStyle(
                              fontSize: 17,
                              color: Theme.of(context).colorScheme.surface,
                              // decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}
