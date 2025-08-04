import '../model/category.dart';

class CategoryRepository {

  static List<Category> categories = [
    Category(name: "Salty"),
    Category(name: "Sweet"),
    Category(name: "Sour"),
  ];

 static Category? getByName(String name) {
    try {
      return categories.firstWhere(
        (category) => category.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  static List<Category?> getByNames(List<String> names) {
    Category? category;
    List<Category?> result = [];
    for (String name in names) {
        category = getByName(name);
        if (category != null) {
            result.add(category);
        }
    }
    return result;
  }
}