import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../model/snack.dart';
import '../model/category.dart';

import '../repositories/snack_repository.dart';
import '../repositories/category_repository.dart';

import '../features/background_image_container.dart';
import '../features/snack_card_widget.dart';
import '../features/teaser_widget.dart';
import '../features/taste_button.dart';

class OrderScreen extends StatelessWidget {
  final Snack teaserSnack;

  const OrderScreen({super.key, required this.teaserSnack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
    
    body:
    BackgroundImageContainer(
      imagePath: "assets/hintergründe/bg_mainscreen.png",
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(left: 16, top: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 58),
                SizedBox(
                  height: 80,
                  child: Text(
                    "Choose Your Favorite\nSnack",
                    style: GoogleFonts.inter(
                      fontStyle: FontStyle.normal,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(
                  height: 40,
                  child: ListView(
                   
                    scrollDirection: Axis.horizontal,
                    children: 
                        [TasteButton(
                          category: Category(icon: Icons.fastfood, name: " All categories"),
                          wedge: true
                          )
                        ]
                        +
                        CategoryRepository.categories
                        .map((category) => TasteButton(category: category))
                        .toList(),
                  ),
                ),
                SizedBox(height: 35),

                TeaserWidget(snack: teaserSnack),
                SizedBox(height: 50),
                SizedBox(
                    height: 30,
                    child: Text(
                      "We Recommend",
                      style: GoogleFonts.inter(
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                        color: Colors.white,
                      ),
                    ),
                  ),
                
                SizedBox(
                  
                  height: 290,
                  child: ListView(
                    
                    scrollDirection: Axis.horizontal,
                    children: SnackRepository().snacks
                        .map((snack) => SnackCardWidget(snack: snack))
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ));
  }
}
