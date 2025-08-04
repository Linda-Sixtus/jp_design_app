import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jp_design_app/features/glossy_widget.dart';
import 'package:jp_design_app/features/glow_button_widget.dart';

import '../screens/order.dart';

import '../model/snack.dart';

class SplashCardWidget extends StatelessWidget {
  final String buttonText;
  final String splashHeadline;
  final Snack teaserSnack;

  const SplashCardWidget({
    super.key,
    required this.buttonText,
    required this.splashHeadline,
    required this.teaserSnack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.only(top: 10, left: 20, right: 20),
        padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
        width: 400,
        height: 210,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 255, 255, 255).withOpacity(0.02),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: const Color.fromARGB(255, 255, 255, 255).withOpacity(0.03),
            width: 2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Text(
                splashHeadline,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 8), // Abstand zwischen Button und Text
            Center(
              child: Text(
                "Explore Angi's most popular snack selection and get instantly happy.",
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 30), // Abstand zwischen Text und Button
            //Das ist der Buttonconainer.
            //Wenn man einen Textbutton einfügt, wird der Containaer selbst zum Button

            GlowButtonWidget(
              width: 200,
              height: 50,
              fontSize: 18,
              buttonText: buttonText, 
              colors:  [
                    const Color.fromARGB(255, 255, 126, 199).withOpacity(1.0),
                    const Color.fromARGB(255, 251, 151, 163).withOpacity(1.0),
                  ], onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => OrderScreen(teaserSnack: teaserSnack))
                    );
                },
                ),
               
          ]
          )
      
    );
  }
}
