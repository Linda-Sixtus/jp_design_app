import 'package:flutter/material.dart';
import '../model/ingredient.dart';

class IngredientRepository {

  IngredientRepository();

   static List<Ingredient> ingredients = [
    Ingredient(name: "sweet", icon: Image.asset("assets/details/Sugar.png")),
    Ingredient(name: "kcal", icon: Image.asset("assets/details/Kcal.png")),
    Ingredient(name: "LowFat", icon: Image.asset("assets/details/LowFat.png")),
    Ingredient(name: "Gluten", icon: Image.asset("assets/details/Gluten 1.png")),
  ];

  static Ingredient? getByName(String name) {
    try {
      return ingredients.firstWhere(
        (ingredient) => ingredient.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  static List<Ingredient?> getByNames(List<String> names) {
    Ingredient? ingredient;
    List<Ingredient?> result = [];
    for (String name in names) {
        ingredient = getByName(name);
        if (ingredient != null) {
            result.add(ingredient);
        }
    }
    return result;
  }
}