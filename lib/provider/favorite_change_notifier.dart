import 'package:flutter/widgets.dart';
import 'package:hive/hive.dart';
import 'package:pizza_resto_v2/data/recipe_box.dart';
import 'package:pizza_resto_v2/models/recipe.dart';

class FavoriteChangeNotifier with ChangeNotifier {
  Recipe recipe;

  FavoriteChangeNotifier(this.recipe);

  bool get isFavorited => recipe.isFavorite;

  int get favoriteCount => recipe.favoriteCount + (recipe.isFavorite ? 1 : 0);

  set isFavorited(bool isFavorited) {
    recipe.isFavorite = isFavorited;

    final Box<Recipe>? box = RecipeBox.box;
    if (box != null) {
      box.put(recipe.title, recipe);
    }

    notifyListeners();
  }
}
