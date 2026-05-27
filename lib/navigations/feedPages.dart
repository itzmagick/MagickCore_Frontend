import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:magickcore/cards/postCard.dart';

class FeedPageItem extends StatelessWidget {
  const FeedPageItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            SizedBox(
              child: Padding(
                padding: const EdgeInsetsGeometry.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              height: 45,
                              width: 45,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Image.asset(
                                "assets/icon/login_image.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 10),
                            InkWell(
                              onTap: () => {},
                              child: Container(
                                height: 40,
                                width: MediaQuery.of(context).size.width * 0.68,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    255,
                                    255,
                                    244,
                                    244,
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Center(
                                  child: Text(
                                    'Créer un post...',
                                    style: TextStyle(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSecondary,
                                      fontSize: 14.5,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                          child: Column(
                            children: [
                              SizedBox(width: 38),
                              Text('Me', style: TextStyle(fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const PostCard(),
            const PostCard(),

            const SizedBox(height: 10),
            InkWell(
              onTap: () => {},
              child: Column(
                children: const [
                  Text('Actualiser'),
                  SizedBox(height: 5),
                  FaIcon(FontAwesomeIcons.refresh),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
