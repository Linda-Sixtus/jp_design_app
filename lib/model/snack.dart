import 'ingredient.dart';
import 'category.dart';

class Snack {
  final String name;
  final String shortDescription;
  final String description;
  final String imagePath;

  List<Ingredient?> ingredients;
  List<Category?> categories = [];

  double price = 0.0; // Optional, can be set later
  int likes = 0; // Optional, can be set later
  double rating = 0; // Optional, can be set later
  

  Snack({
    required this.name,
    required this.shortDescription,
    this.ingredients = const [],
    this.categories = const [],
    required this.description,
    required this.imagePath,
    required this.price,
    required this.likes,
    required this.rating
  });
}