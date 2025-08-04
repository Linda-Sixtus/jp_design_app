import 'package:flutter/material.dart';
import 'package:jp_design_app/features/glossy_widget.dart';

import '../features/background_image_container.dart';
import '../features/splash_card_widget.dart';

import '../model/snack.dart';

import '../repositories/snack_repository.dart';



class SplashScreen extends StatelessWidget {

  SplashScreen({super.key});

  final Snack teaserSnack = SnackRepository().snacks[0];

  @override
    Widget build(BuildContext context) {
      return BackgroundImageContainer(child: 
      Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            //CHICKEN================================================
            Transform.scale(
              scale: 1.42,
              child: Transform.translate(
                offset: Offset(38, 130),
                child: Image.asset(
                  "assets/grafiken/cupcake_chick.png",

                  fit: BoxFit.cover,
                ),
              ),
            ),
            //CHICKEN================================================
            Transform.scale(
              scale: 2.38,
              child:
                Container(
                  decoration: BoxDecoration(
                   
                  ),
                  child: Transform.translate(
                    offset: Offset(-28, 220),
                    child: Image.asset("assets/grafiken/T2.png",  color: Colors.white.withAlpha(128), 
                    ),
                  ),
                ),
            ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  //---------------------------------BUTTONLISTE-SÜß-SALZIG-SCHARF-SAUER-----================================================
                  //TeaserWidget(snack: SnackRepository.snacks[1]),
              //    SnackCardWidget(snack: SnackRepository.snacks[1]),
                
                  //---------------------------------BUTTONLISTE-SÜß-SALZIG-SCHARF-SAUER-----================================================
                  Spacer(),
                  Container(
                    alignment: Alignment.bottomCenter,
                    padding: EdgeInsets.only(bottom: 100),
                    //Splashcard================================================
                    child: Stack(
                        children: [
                           Container(
                             decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 255, 255, 255).withOpacity(0.02),
                              borderRadius: BorderRadius.circular(30),
                             ),
                             margin: const EdgeInsets.only(top: 10, left: 20, right: 20),
                             child: GlossyWidget(
                               child: Image.asset(
                                "assets/grafiken/card mask.png", 
                                width: 380,
                                height: 220,
                                fit: BoxFit.cover),
                             ),
                           )
                          ,
                          SplashCardWidget(
                            splashHeadline: "Feeling Snackish today?",
                            buttonText: "Order Now",
                            teaserSnack: teaserSnack,
                          ),
                        ],
                      ), 
                    //Splashcard================================================
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

}