import 'package:flutter/material.dart';
import 'package:magickcore/bottomSheets/signBottomSheet.dart';
import 'package:magickcore/widgets/inputs.dart';
import 'package:magickcore/widgets/litles.dart';
import 'package:magickcore/layouts/login.dart';
// import 'package:magickcore/widgets/modals.dart';
import 'package:magickcore/layouts/birthdaydate.dart';
import 'package:magickcore/widgets/buttons.dart';
import 'package:magickcore/main.dart';

class SignPage extends StatefulWidget {
  const SignPage({super.key});

  @override
  State<SignPage> createState() => _SignPageState();
}

class _SignPageState extends State<SignPage> {
  // bool _isVisible = false;
  // bool _containerIsVisible = true;

  // Future<void> _show() async {
  //   await Future.delayed(const Duration(microseconds: 700));
  //   setState(() {
  //     _isVisible = !_isVisible;
  //     _containerIsVisible = !_containerIsVisible;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            SizedBox(
              child: Image.asset(
                'assets/icon/login_image.jpg',
                fit: BoxFit.cover,
              ),
            ),

            Column(
              children: [
                const SizedBox(height: 145),
                Padding(
                  padding: const EdgeInsetsGeometry.symmetric(
                    horizontal: 20,
                    vertical: 30,
                  ),
                  child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 30,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.onPrimary,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Theme.of(
                                  context,
                                ).extension<CoreColorsPersonalizer>()!.shadows,
                                blurRadius: 12,
                                offset: const Offset(2, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              const MainLitleApp(),
                              const SizedBox(height: 10),
                              const SignLitle(),
                              const SizedBox(height: 16),

                              const EmailInput(),

                              const SizedBox(height: 20),
                              const PasswordInput(
                                hint: 'Entrez votre mot de passe',
                                label: 'Mot de passe',
                              ),
                              const SizedBox(height: 20),
                              const PasswordInput(
                                hint: 'Entrez le même mot de passe',
                                label: 'Confirmer le mot de passe',
                              ),

                              const SizedBox(height: 20),

                              MainButton(
                                texte: "S'inscrire",
                                action: () => {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const BirthdayDate(),
                                    ),
                                  ),
                                },
                              ),

                              const SizedBox(height: 16),

                              InkWell(
                                onTap: () => {SignInBottomSheet(context)},
                                child: Text(
                                  "Autre methode d'inscription",
                                  style: TextStyle(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    backgroundColor: const Color.fromARGB(
                                      255,
                                      246,
                                      242,
                                      242,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 15),

                              Column(
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Text('Vous avez un compte ? '),
                                      InkWell(
                                        onTap: () => {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  const Login(),
                                            ),
                                          ),
                                        },
                                        child: Text(
                                          "Connectez-vous",
                                          style: TextStyle(
                                            color: Theme.of(context)
                                                .extension<
                                                  CoreColorsPersonalizer
                                                >()!
                                                .blue,
                                            decoration:
                                                TextDecoration.underline,
                                            decorationColor: Theme.of(context)
                                                .extension<
                                                  CoreColorsPersonalizer
                                                >()!
                                                .blue,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              const SizedBox(height: 15),
                              InkWell(
                                onTap: () => {},
                                child: Text(
                                  "Conditions d'utilisations",
                                  style: TextStyle(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSecondary,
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
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                ),
              ],
            ),
            // _isVisible
            //     ? const Center(child: ModalsContainer())
            //     : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
