import 'package:flutter/material.dart';

class GlowButtonWidget extends StatelessWidget {
  final String buttonText;
  final List<Color> colors;
  double? width = 200;
  double? height = 50;
  double? fontSize = 11;
  void Function() onPressed;

  GlowButtonWidget({
    super.key,
    required this.buttonText,
    required this.colors,
    required this.onPressed,
    this.width,
    this.height,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return  Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 238, 173, 249).withOpacity(0.5),
              spreadRadius: 3,  
              blurRadius: 20,
              offset: Offset(-3, 7)
            ),
            BoxShadow(
              color: const Color.fromARGB(255, 238, 173, 249).withOpacity(0.9),
              spreadRadius: -3,  
              blurRadius: 5,
              offset: Offset(0, 1)
            )
          ],
        
          color: Colors.purple.withOpacity(1.0),
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color.fromARGB(255, 255, 255, 255).withOpacity(0.05),
            // Randfarbe
            width: 2,
          ),
        ),
        child: TextButton(
          onPressed: onPressed,
          child: Text(
            buttonText,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w800,
              color: Color.fromARGB(255, 255, 255, 255).withOpacity(0.7),
            ),
          ),
        ),
      
    );
  }
}
