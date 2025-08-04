import 'package:flutter/material.dart';
import 'package:jp_design_app/model/snack.dart';
import 'package:jp_design_app/model/ingredient.dart';

class BottomSheetWidget extends StatelessWidget {
  const BottomSheetWidget({super.key, required this.snack});

  final Snack snack;

  @override
  Widget build(BuildContext context) {
    return Container(
                //Hier verkleinert man das ganze modal button sheet
            margin: EdgeInsetsDirectional.only(end: 0.0, start: 0.0, top: 100.0),
            width: 800,
            height: 400,
            decoration: BoxDecoration( 
              color: const Color.fromARGB(255, 46, 45, 44).withOpacity(1.0),
              borderRadius: BorderRadius.circular(13),
            ),

            child: 
            Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                    padding: const EdgeInsets.only(right: 1.0, left: 1.0),
                    child: Container(
                    margin: EdgeInsetsDirectional.only(top: 5.4, ),
                    height: 40,
                    color: const Color.fromARGB(255, 46, 45, 44).withOpacity(1.0),
                    ),
                    ),
                
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Transform.translate(
                        offset: Offset(0, -180),
                        child: Image.asset(
                        snack.imagePath,
                        width: 400,
                        height: 400,
                        ),
                      ),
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
                            "200",
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              color: Color.fromARGB(
                                255,
                                255,
                                255,
                                255,
                              ).withOpacity(0.7),
                              fontSize: 13,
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
                        style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 6,
                    ), // Abstand zwischen Button und Text
                    Center(
                      child: Text(
                        snack.description,
                        textAlign: TextAlign.center,
                        style: TextStyle(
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
                    const SizedBox(
                      height: 12,
                    ),
                    Center(
                      child: Text(
                        "₳ ${snack.price.toString()}",
                        style: TextStyle(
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
                    SizedBox(height: 10),
                    
                    //==================INGREDIENT_ICONS=================================
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding( 
                          padding: const EdgeInsets.only(left: 40.0),
                          child: Column( 
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [Text("Ingredients",
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 11,
                            ),
                            ),
                            SizedBox(height: 10,),
                            SizedBox(
                          height: 30,
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 15,
                                  mainAxisSpacing: 5,
                                  crossAxisSpacing: 5,
                                  childAspectRatio: 1,
                                ),
                            itemCount: snack.ingredients.length,
                            itemBuilder: (context, index) {
                              final Ingredient? ingredient = snack.ingredients[index];
                              return SizedBox(
                                width: 15,
                                height: 15,
                                child: ingredient?.icon,
                              );
                            },
                          ),
                        ),
                            ]
                          ),
                        ),
                      ],
                    ),
                    Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [ 
                         Padding(
                            padding: const EdgeInsets.only(left: 40.0),
                            child: Column( 
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Reviews",
                                style: TextStyle(
                                    color: Colors.white.withOpacity(0.7),
                                    fontSize: 11,
                                  ),
                                ),
                                SizedBox(height: 10,),
                                Container(
                                  child: GridView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 15,
                                        mainAxisSpacing: 1,
                                        crossAxisSpacing: 5,
                                        childAspectRatio: 1,
                                      ),
                                  itemCount: 5,
                                  itemBuilder: (context, index) {
                                    return SizedBox(
                                      width: 15,
                                      child: index < snack.rating.floor() 
                                              ? Image.asset("assets/details/Star Filled.png") 
                                              : Image.asset("assets/details/Star.png"),
                                    );
                                  },
                                  ),
                                ),   
                            Text("${snack.rating}", style: TextStyle(color: Colors.white)) 
                              ]
                          ),



                        ),
                      ],
                    ),
                     //==================INGREDIENT_ICONS===============================
                    //Das ist der Buttonconainer.
                    //Wenn man einen Textbutton einfügt, wird der Containaer selbst zum Button
                    Container(
                      margin: const EdgeInsets.only(top: 20),
                      width: 365,
                      height: 50,
                      decoration: BoxDecoration(
                        color:
                            false // isActive
                            ? const Color.fromARGB(255,199,159,206,).withOpacity(0.9)
                            : Colors.purple.withOpacity(1.0),
                        gradient: LinearGradient(
                          colors: [
                            const Color.fromARGB(255,255,126,199,).withOpacity(1.0),
                            const Color.fromARGB(255,251,151,163,).withOpacity(1.0),
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color.fromARGB(255,255,255,255,).withOpacity(0.05),
                          // Randfarbe
                          width: 2,
                        ),
                      ),
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          "Add to order for ₳ 8.99",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255,255,255,255,).withOpacity(0.7),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 100)
                    ],
                  ),
                );
                }
              }
