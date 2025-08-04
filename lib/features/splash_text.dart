import 'package:flutter/material.dart';

class SplashText {
  final String name;
  final Icon icon;
  SplashText({required this.name, required this.icon});
}

class OrderFirst {
  final String name;
  final String shortDescription;
  final String description;
  List<SplashText> ingredients;
  double price = 0.0; // Optional, can be set later
  int likes = 0; // Optional, can be set later
  int rating = 0; // Optional, can be set later
  OrderFirst({
    required this.name,
    required this.shortDescription,
    this.ingredients = const [],
    required this.description,
  });
}
