import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderSizeWidget extends StatefulWidget {
  OrderSizeWidget({super.key});

  @override
  State<OrderSizeWidget> createState() => _OrderSizeWidgetState();
}

class _OrderSizeWidgetState extends State<OrderSizeWidget> {

  int orderSize = 1;
  int quantity = 1;

  _OrderSizeWidgetState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width:365,
      height: 33,
      padding: EdgeInsets.all(0),
      
      child: Row(
        children:  [
          Container(
          
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: const Color.fromARGB(255, 57, 57, 57),
            //color: const Color.fromARGB(255, 50, 146, 230),
            ),
            width: 175,
            child: Row(
              children: [
                createSizeButton("Small", 1, 52),
                SizedBox(
                  width: 1,
                  height: 11,
                  child: VerticalDivider(
                    color: Colors.white.withOpacity(0.1),
                    thickness: 1.0,
                  ),
                ),
               createSizeButton("Medium", 2, 63),
                SizedBox(
                  width: 1,
                  height: 11,
                  child: VerticalDivider(
                    color: Colors.white.withOpacity(0.1),
                    thickness: 1.0,
                  ),
                ),
                createSizeButton("Large", 3, 57),
              ]),
          ),
            
           Row(
           children: [
         // Spacer(),
         SizedBox(width: 75),
            Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: const Color.fromARGB(255, 57, 57, 57),
                  border: BoxBorder.all(color:  Color.fromARGB(255, 83, 83, 83),)
                ),
              child: 
              SizedBox(
                
                width: 30,
                height: 35,
               child: Container(
                width: 30,
                height: 35,
                 child: FittedBox(
                   child: TextButton(
                        onPressed: () => {
                            setState(() {
                            quantity--;
                            if (quantity < 1) {
                              quantity = 1;
                            }
                          }
                          )
                        },
                        child: Text(
                          "-",
                          style: GoogleFonts.inter(
                           
                            color: const Color.fromARGB(255, 227, 226, 226),
                            fontSize: 110,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                 ),
               ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 13, top: 5),
              child: SizedBox(
              width: 24,
              height: 35,
              child: Text("$quantity", 
              style: GoogleFonts.inter(
               // textStyle: TextStyle(textBaseline: TextBaseline()) 
                color: const Color.fromARGB(255, 227, 226, 226),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              )),
            )),
            Container(
                decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: const Color.fromARGB(255, 57, 57, 57),
                border: BoxBorder.all(color:  Color.fromARGB(255, 83, 83, 83),)
              //color: const Color.fromARGB(255, 50, 146, 230),
              ),
              child: Container(
                 padding: EdgeInsets.all(0),
                width: 30,
                height: 35,
                child: FittedBox(
                  
                      child: TextButton(
                      onPressed: () => {
                        setState(() {
                          quantity++;
                          if (quantity > 9) {
                            quantity = 9;
                          }
                        }
                        )
                      },
                      child: Text(
                        "+",
                        style: GoogleFonts.inter(
                          color: const Color.fromARGB(255, 227, 226, 226),
                          fontSize: 110,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ),
              ),
            ),

            ],
          
          ),
        ]
      )
      
    );
  }

  Widget createSizeButton(String text, int index, double width) {
    bool active = (index == orderSize);

    return Container(
            padding: EdgeInsets.all(0),
            width: width,
            height: 29,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: active ? 
                const Color.fromARGB(255, 85, 85, 85) : 
                const Color.fromARGB(255, 57, 57, 57),
            ),
            child: FittedBox(
              
              child: TextButton(
                onPressed: () => {
                  setState(() {
                    orderSize = index;
                  })
                },
                child: Text(
                  text,
                  style: GoogleFonts.inter(
                    color: active ? const Color.fromARGB(255, 227, 226, 226)
                    : const Color.fromARGB(255, 160, 160, 160),
                    fontSize: 20,
                  ),
                ),
              )
            ),
          );
  }
}

