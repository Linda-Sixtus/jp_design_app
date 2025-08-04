import 'package:flutter/material.dart';
import 'package:jp_design_app/features/bottom_sheet_widget.dart';
import 'package:jp_design_app/features/glow_button_widget.dart';
import 'package:jp_design_app/screens/detail.dart';
import '../model/snack.dart';

import '../features/glossy_widget.dart';

class TeaserWidget extends StatelessWidget {
  const TeaserWidget({super.key, required this.snack});

  final Snack snack;

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: EdgeInsets.only(left: 10, top: 3, right: 10, bottom: 3),
      width: 500, // Breite des Containers
      height: 255, // Höhe des Containers
      decoration: BoxDecoration(
        color: Colors.purple.withOpacity(
          0.0,
        ), // Hintergrundfarbe mit Transparenz
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Center(
            child: GlossyWidget(
              child: Image.asset(
                'assets/details/cut_card.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.only(left: 27, top: 20, right: 37),
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        snack.name,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Spacer(),
                      Image.asset(
                        'assets/grafiken/star.png',
                        width: 24,
                        height: 24,
                      ),
                      Text(
                        "${snack.rating}",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.normal,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5), // Abstand zwischen Text und Bild

                  SizedBox(
                    width: 180,
                    child: Text(
                      snack.description,
                      textAlign: TextAlign.left,
                      maxLines: 3,
                      style: TextStyle(
                        fontSize: 10,
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.normal,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "₳ ${snack.price}",
                    textAlign: TextAlign.left,
                    style: TextStyle(fontSize: 17, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 40), // Abstand zwischen Text und Bild

                  GlowButtonWidget(
                  
                    width: 120,
                    height: 40,
                    buttonText: "Add to order",
                    fontSize: 13,
                    colors: [
                      const Color.fromARGB(255, 187, 141, 225).withOpacity(1.0),
                      const Color.fromARGB(255, 144, 140, 245).withOpacity(1.0),
                    ],
                    onPressed: () {
                      showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        sheetAnimationStyle: AnimationStyle(
                          duration: Duration(milliseconds: 800),
                        ),
                        backgroundColor: Colors.transparent,
                        barrierLabel: MaterialLocalizations.of(
                          context,
                        ).modalBarrierDismissLabel,
                        builder: (BuildContext context) {
                          return Container(
                            height: 900,
                            child: DetailScreen(snack: snack),
                          );
                        },
                      );
                    },
                  ),
                  /*child: const Text(
                          'Add to order',
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),*/
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.only(left: 170, top: 60),
            child: Image.asset(snack.imagePath, width: 200, height: 200),
          ),
        ],
      ),
    );
  }
}
