import 'package:flutter/material.dart';

import 'screens/order.dart';
import 'screens/splash.dart';

import 'package:jp_design_app/features/bottom_sheet_widget.dart';
import 'package:jp_design_app/features/background_image_container.dart';
import 'package:jp_design_app/repositories/snack_repository.dart';
import 'features/snack_card_widget.dart';
import 'features/splash_card_widget.dart';

// import 'package:vector_math/vector_math_64.dart';

//SNACKISH START------------------------------------------------------------->>
//--------------------------------------------------------->>

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //------------------------------------>>
      debugShowCheckedModeBanner: false,
      //------------------------------------>>
      title: 'JP_Snackish_Design',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:   Scaffold(
        body: BackgroundImageContainer(
          child: SplashScreen()
          // OrderScreen(teaserSnack: SnackRepository().snacks[0],)
          ),
        ),//OrderScreen(teaserSnack: SnackRepository().snacks[0],), //const MyHomePage(title: 'JP Aufgabe'),
    );
  }
}


/*
//****************************************************************************************** */
//****************************************************************************************** */
//Seitenbauplan
//****************************************************************************************** */
//****************************************************************************************** */
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundImageContainer(
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            //CHICKEN================================================
            /*Transform.scale(
              scale: 1.42,
              child: Transform.translate(
                offset: Offset(38, 130),
                child: Image.asset(
                  "assets/grafiken/cupcake_chick.png",

                  fit: BoxFit.cover,
                ),
              ),
            ),*/
            //CHICKEN================================================
            SizedBox(
              height: 280,
              child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: SnackRepository().snacks.map((snack) => SnackCardWidget(snack: snack)).toList(),
                    ),
            ),

            BottomSheetWidget(snack: SnackRepository().snacks[0]),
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
                    child: SplashCardWidget(
                      splashHeadline: "Feeling Snackish today?",
                      buttonText: "Order Now",),
                    //Splashcard================================================
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//****************************************************************************************** */
//****************************************************************************************** */
//Seitenbauplan
//****************************************************************************************** */
//****************************************************************************************** */
*/