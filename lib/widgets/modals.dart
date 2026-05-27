import 'package:flutter/material.dart';
import 'package:magickcore/main.dart';

class ModalsContainer extends StatelessWidget {
  const ModalsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 200),
        Padding(
          padding: const EdgeInsetsGeometry.symmetric(
            horizontal: 20,
            vertical: 30,
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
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
            child: const Column(
              children: [
                SizedBox(child: Text('Bienvenue sur Core')),

                SizedBox(height: 20),

                SizedBox(height: 20),

                
              ],
            ),
          ),
        ),
      ],
    );
  }
}
