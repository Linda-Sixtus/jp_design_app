import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jp_design_app/features/glow_button_widget.dart';

import '../model/snack.dart';
import '../model/ingredient.dart';

import '../features/glossy_widget.dart';
import '../features/order_size_widget.dart';

class DetailScreen extends StatelessWidget {
  final Snack snack;

  const DetailScreen({super.key, required this.snack});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(60),
            margin: EdgeInsetsDirectional.only(
              end: 0.0,
              start: 0.0,
              top: 95.0,
            ),
            width: 800,
            height: 800,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 46, 45, 44).withOpacity(1.0),
              borderRadius: BorderRadius.circular(13),
            ),
          ),
                Transform.translate(
                  offset: Offset(366, 120),
                  child:
                Container(
                decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: const Color.fromARGB(255, 57, 57, 57),
                border: BoxBorder.all(color:  Color.fromARGB(255, 83, 83, 83),)
              //color: const Color.fromARGB(255, 50, 146, 230),
              ),
              child: Container(
                 padding: EdgeInsets.only(left: 0),
                width: 28,
                height: 28,
                child:
                 FittedBox(
                    
                        child: TextButton(
                        onPressed: () =>{
                         Navigator.pop(context)
                        },
                        child: Icon(
                          Icons.close_rounded,
                          color: const Color.fromARGB(255, 227, 226, 226).withAlpha(128),
                          size: 50
                        ),
                  
                      ),
                  ),
                ),
              ),
            ),

          Transform.translate(
            offset: Offset(0, -30),
            child: Image.asset(snack.imagePath, width: 400, height: 400),
          ),
          Container(
            child: Stack(
              children: [
                // Glossy Card in background
                Transform.translate(
                  offset: Offset(20, 278),
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.all(Radius.circular(32)),
                    child: Container(
                      decoration: BoxDecoration(
                        border: BoxBorder.all(
                          color: const Color.fromARGB(255, 255, 255, 255).withAlpha(25)),
                          borderRadius: BorderRadius.all(Radius.circular(29)),
                          
                      //  color: Colors.red,
                      ),
                    child: GlossyWidget(
                      child:  Image.asset(
                        "assets/grafiken/card mask.png",
                        width: 360,
                        height: 300,
                        fit: BoxFit.cover,
                      )
                    ),
                  )),
                ),
                // Info Card on top of the glossy panel
                Container(
                  
                  child: Transform.translate(
                    offset: Offset(0, 205),

                    // Card-Infos main container
                    child: Container(
                      padding: EdgeInsets.all(20),
                      color: Colors.transparent,
                      height: 550,
                      width: 380,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 30),
                          Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Icon(
                                      Icons.favorite_outline,
                                      color: Colors.white.withOpacity(0.5),
                                      size: 15,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      "${snack.likes}",
                                      textAlign: TextAlign.end,
                                      style: GoogleFonts.inter(
                                        color: Color.fromARGB(
                                          255,
                                          255,
                                          255,
                                          255,
                                        ).withOpacity(0.7),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                         
                          Center(
                            child: Text(
                              snack.name,
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 6,
                          ), // Abstand zwischen Button und Text
                          Center(
                            child: SizedBox(
                              width: 320,
                              child: Text(
                                
                                snack.description,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.inter(
                                  color: Color.fromARGB(
                                    255,
                                    255,
                                    255,
                                    255,
                                  ).withOpacity(0.7),
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Center(
                            child: Text(
                              "₳ ${snack.price.toString()}",
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          SizedBox(height: 15),

                          //====================DIVIDER=======================>>
                          SizedBox(
                            width: 315,
                            child: Divider(
                              color: Colors.white.withOpacity(0.2),
                              thickness: 2.5,
                            ),
                          ),

                          //====================DIVIDER=======================>>
                          SizedBox(height: 20),

                          //==================INGREDIENT_ICONS=================================
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 200,
                                width: 300,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 10.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          SizedBox(
                                            height: 200,
                                            width: 140,
                                            child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Ingredients",
                                                style: GoogleFonts.inter(
                                                  color: Colors.white.withOpacity(
                                                    0.7,
                                                  ),
                                                  fontSize: 11,
                                                ),
                                              ),
                                              SizedBox(height: 10),
                                              SizedBox(
                                                height: 30,
                                                child: GridView.builder(
                                                  shrinkWrap: true,
                                                  physics:
                                                      NeverScrollableScrollPhysics(),
                                                  gridDelegate:
                                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                                        crossAxisCount: 6,
                                                        mainAxisSpacing: 5,
                                                        crossAxisSpacing: 5,
                                                        childAspectRatio: 1,
                                                      ),
                                                  itemCount:
                                                      snack.ingredients.length,
                                                  itemBuilder: (context, index) {
                                                    final Ingredient? ingredient =
                                                        snack.ingredients[index];
                                                    return SizedBox(
                                                      width: 15,
                                                      height: 15,
                                                      child: ingredient?.icon,
                                                    );
                                                  },
                                                ),
                                              ),
                                            ],
                                          )),
                                          SizedBox(
                                            height: 200,
                                            width: 140,
                                            child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 30.0,
                                                ),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      "Reviews",
                                                      style: GoogleFonts.inter(
                                                        color: Colors.white
                                                            .withOpacity(0.7),
                                                        fontSize: 11,
                                                      ),
                                                    ),
                                                    SizedBox(height: 10),
                                                    SizedBox(
                                                      width: 205,
                                                      height: 20,
                                                      child: ListView(
                                                        scrollDirection: Axis.horizontal,
                                                        children: getStarField() +
                                                        [SizedBox(
                                                          width: 40,
                                                          height: 20,
                                                          child: Text(
                                                            "   ${snack.rating}",
                                                            style: TextStyle(
                                                              fontSize: 12,
                                                              color: Colors.white,
                                                            ),
                                                        ),
                                                        )],
                                                      ),
                                                    ),
                                                   
                                                  ],
                                                ),
                                              ),
                                              
                                            ],
                                          )
                                          ),
                                          
                                        ],
                                      ),
                                      
                                    ],
                                  ),
                                ),
                              ),
                              
                            ],
                          ),

                          //==================INGREDIENT_ICONS===============================
                          //Das ist der Buttonconainer.
                          //Wenn man einen Textbutton einfügt, wird der Containaer selbst zum Button
                   
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 20, top: 700),
            child:  OrderSizeWidget(),
          ),


          Container(
            margin: EdgeInsets.only(left: 20, top: 765),
            child: GlowButtonWidget(
              fontSize: 18,
              width: 365,
              height: 50,
              buttonText: "Add to order for ₳ ${snack.price}",
              colors:[
                    const Color.fromARGB(255, 233, 112, 196).withOpacity(1.0),
                    const Color.fromARGB(255, 246, 158, 163).withOpacity(1.0),
                  ],
              onPressed: () => {}
            ),
          ),
        ],
      ),
    );
  }


  List<Widget> getStarField() {

    List<Widget> starField = [];

    for (int i = 1; i <= 5; i++) {
      starField.add(
        Padding(
          padding: const EdgeInsets.only(top: 1.0, right: 3),
          child: SizedBox(
            width: 12,
            child:
              i <= snack.rating.floor()
              ? Image.asset(
                  "assets/details/Star Filled.png",
                )
              : Image.asset(
                  "assets/details/Star.png",
                ),
          ),
        )
      );
    }
    return starField;
  }
}
