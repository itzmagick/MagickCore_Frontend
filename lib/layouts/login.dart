import 'package:flutter/material.dart';
import 'package:magickcore/bottomSheets/passwordForgot.dart';
import 'package:magickcore/main.dart';
import 'package:magickcore/widgets/buttons.dart';
import 'package:magickcore/widgets/inputs.dart';
import 'package:magickcore/layouts/feed.dart';
import './sign.dart';
import 'package:magickcore/widgets/litles.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _Login();
}

class _Login extends State<Login> {
  @override
  Widget build(BuildContext context) {
    // final  CoreColors = Theme.of(context).extension<CoreColorsPersonalizer>()!;
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            SizedBox(
              child: Image.asset(
                "assets/icon/login_image.jpg",
                fit: BoxFit.cover,
              ),
            ),

            Column(
              children: [
                const SizedBox(height: 250),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 30,
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 30,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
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
                        const SizedBox(child: Text('Bienvenue sur')),
                        const SizedBox(height: 4),
                        const MainLitleApp(),
                        const SizedBox(height: 10),
                        const LogLitle(),
                        const SizedBox(height: 16),
                        const EmailInput(),
                        const SizedBox(height: 20),
                        const PasswordInput(
                          hint: 'Entrez votre mot de passe',
                          label: 'Mot de passe',
                        ),

                        const SizedBox(height: 20),

                        MainButton(
                          texte: 'Se connecter',
                          action: () => {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const FeedPage(title: 'Feed'),
                              ),
                            ),
                          },
                        ),

                        const SizedBox(height: 15),

                        Column(
                          children: [
                            InkWell(
                              onTap: () => {
                                showModalBottomSheet(
                                  context: context,
                                  builder: (context) =>
                                      const PaswordForgotSheet(),
                                ),
                              },
                              child: Text(
                                'Mot de passe oublié ?',
                                style: TextStyle(
                                  color: Theme.of(
                                    context,
                                  ).extension<CoreColorsPersonalizer>()!.blue,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text('Pas de compte ? '),
                                InkWell(
                                  onTap: () => {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const SignPage(),
                                      ),
                                    ),
                                  },
                                  child: Text(
                                    "S'inscrire",
                                    style: TextStyle(
                                      color: Theme.of(context)
                                          .extension<CoreColorsPersonalizer>()!
                                          .blue,
                                      decoration: TextDecoration.underline,
                                      decorationColor: Theme.of(context)
                                          .extension<CoreColorsPersonalizer>()!
                                          .blue,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
