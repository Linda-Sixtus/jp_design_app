import 'package:flutter/material.dart';

class BackgroundImageContainer extends StatelessWidget {
 final Widget child; // Placeholder for the child widget
 final String? imagePath;

  const BackgroundImageContainer({super.key, required this.child, this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.none,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            imagePath ?? 'assets/hintergründe/bg_startscreen.png',
          ), // Pfad zum Hintergrundbild
          fit: BoxFit.cover, // Deckt den gesamten Container ab
        ),
      ),
      child: child,
    );
  }
}
