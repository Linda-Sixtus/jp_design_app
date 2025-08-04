import 'package:flutter/material.dart';
import 'package:jp_design_app/model/snack.dart';
import '../screens/detail.dart';

class SnackCardWidget extends StatelessWidget {
  final Snack snack;
  const SnackCardWidget({super.key, required this.snack});

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      width: 240, // Breite der Karte
      height: 280, // Höhe der Karte
      child: InkWell( 
        onTap: () => {
            showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  sheetAnimationStyle: AnimationStyle(duration: Duration(milliseconds: 800)),
                  backgroundColor: Colors.transparent,
                  barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
                  builder: (BuildContext context) {
                    return Container(
                      height: 900,
                      child: DetailScreen(snack: snack)
                    );
                  }
                )
          },
        child: Card( 
        color: Colors.transparent, // Transparenter Hintergrund
        elevation: 1, // Schatteneffekt der Karte
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30), // Abgerundete Ecken
        ),
        margin: const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
        //  color: const Color.fromARGB(255, 126, 108, 130),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30), // Abgerundete Ecken
            border: Border.all(
              // Randstil
              color: const Color.fromARGB(
                255,
                210,
                192,
                244,
              ).withOpacity(0.2), // Randfarbe
              width: 2, // Randbreite
            ),
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 255, 255, 255).withOpacity(0.2),
                const Color.fromARGB(255, 144, 140, 245).withOpacity(0.8),
                const Color.fromARGB(255, 140, 91, 234).withOpacity(0.6),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 8,
              bottom: 8,
            ),
            child: Column(
              children: [
                Image.asset(
                  snack.imagePath,
                  width: 160,
                  height: 160,
                ),
                const SizedBox(height: 10), // Abstand zwischen Bild und Text
                Container(
                  alignment: Alignment.topLeft,
                  child: Text(
                    snack.name,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  child: Text(
                    snack.shortDescription,
                    style: TextStyle(fontSize: 12, color: Colors.white),
                  ),
                ),
                SizedBox(height: 10), // Abstand zwischen Text und Preis
                Row(
                  children: [
                    Text(
                      "₳ ${snack.price}",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Spacer(),
                    Icon(
                      Icons.favorite_outline_outlined,
                      color: const Color.fromARGB(255, 255, 255, 255),
                      size: 18,
                    ),
                    Text(
                      " ${snack.likes}",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      ),
    );
  }
}
