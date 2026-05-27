import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:magickcore/main.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        const SizedBox(width: 5),
                        Container(
                          height: 30,
                          width: 30,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Image.asset(
                            "assets/icon/login_image.jpg",
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'itzfxmagick',
                          style: TextStyle(
                            fontSize: 18,
                            color: Theme.of(context).colorScheme.onSecondary,
                          ),
                        ),
                        const SizedBox(width: 5),
                        FaIcon(
                          FontAwesomeIcons.certificate,
                          size: 16,
                          color: const Color.fromARGB(255, 68, 171, 255),
                        ),
                        const SizedBox(width: 66),
                        InkWell(
                          onTap: () => {},
                          child: Container(
                            height: 24,
                            width: 80,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.onPrimary,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color.fromARGB(255, 198, 198, 198),
                                  blurRadius: 1,
                                  offset: Offset(1, 1),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                'Suivre',
                                style: TextStyle(
                                  color: Theme.of(context)
                                      .extension<CoreColorsPersonalizer>()!
                                      .roseLight,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              Row(
                children: [
                  const SizedBox(width: 5),
                  SizedBox(
                    height: 450,
                    width: 307,
                    child: Image.asset(
                      "assets/icon/login_image.jpg",
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  SizedBox(width: 10),
                  Text(
                    'Superbe! Vue de puis l alaska',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                  SizedBox(width: 20),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),

          Column(
            children: [
              const SizedBox(height: 200),
              IconButton(
                onPressed: () => {},
                icon: const FaIcon(FontAwesomeIcons.heart),
              ),
              const Text('27k'),
              const SizedBox(height: 12),
              IconButton(
                onPressed: () => {},
                icon: const FaIcon(FontAwesomeIcons.comment),
              ),
              const Text('879'),
              const SizedBox(height: 12),
              IconButton(
                onPressed: () => {},
                icon: const FaIcon(FontAwesomeIcons.share),
              ),
              const SizedBox(height: 12),
              IconButton(
                onPressed: () => {},
                icon: const Icon(Icons.control_point_sharp),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ],
      ),
    );
  }
}
