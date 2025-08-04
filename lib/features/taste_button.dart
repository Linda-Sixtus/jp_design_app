import 'package:flutter/material.dart';

import '../model/category.dart';

class TasteButton extends StatefulWidget {
  final Category category;
  bool wedge = false;

  TasteButton({super.key, required this.category, this.wedge = false});
  @override
  State<TasteButton> createState() => _TasteButtonState();
}

class _TasteButtonState extends State<TasteButton> {
  bool isActive = false;
  Category get category => widget.category;
  bool? get wedge => widget.wedge;
  @override
  Widget build(BuildContext context) {
    return  Container(
        margin: EdgeInsets.only(right: 8),
        decoration: BoxDecoration(
          
          color: const Color.fromARGB(255, 255, 255, 255).withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color.fromARGB(255, 255, 255, 255).withOpacity(0.25),
            width: 2,
          ),
        ),
        child: TextButton(
          onPressed: () => {
            //callback in the Parameter of the Method setState
            setState(() {
              isActive = !isActive; // Toggle the active state
            }),
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('${category.name} taste selected!'))),
          },
          child: Row(
            children: [
              category.icon != null ? Icon(
                category.icon, 
                color: Color.fromARGB(255, 255, 255, 255).withOpacity(0.7),) : Container(),
              Text(
                category.name,
                style: TextStyle(
                  color: Color.fromARGB(255, 255, 255, 255).withOpacity(0.7),
                ),
              ),
              wedge == true ? Icon(
                Icons.expand_more, 
                color: Color.fromARGB(255, 255, 255, 255).withOpacity(0.7),
                size: 22,
                ) : Container(),
            ],
          ),
        ),
      
    );
  }
}
