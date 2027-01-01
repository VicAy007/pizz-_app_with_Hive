import 'package:material_ui/material_ui.dart';
import 'package:pizza_resto_v2/models/recipe.dart';

class RecipeItemWidget extends StatelessWidget {
  final Recipe recipe;
  final Object recipeKey;
  const RecipeItemWidget({
    super.key,
    required this.recipe,
    required this.recipeKey,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/recipe',
          arguments: {'recipe': recipe, 'heroTag': 'imageRecipe_$recipeKey'},
        );
      },
      child: Card(
        margin: EdgeInsets.all(8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Colors.grey, width: 1),
        ),
        elevation: 5,

        child: Row(
          children: [
            Hero(
              tag: 'imageRecipe_$recipeKey',
              child: Image.asset(
                recipe.imageUrl,
                fit: BoxFit.cover,
                width: 100,
                height: 100,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Container(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      recipe.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  Text(
                    recipe.user,
                    style: TextStyle(fontSize: 16, color: Colors.grey[500]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
