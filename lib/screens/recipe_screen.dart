import 'package:material_ui/material_ui.dart';
import 'package:pizza_resto_v2/models/recipe.dart';
import 'package:pizza_resto_v2/provider/favorite_change_notifier.dart';
import 'package:pizza_resto_v2/widgets/favorite_widget.dart';
import 'package:provider/provider.dart';

class RecipeScreen extends StatelessWidget {
  final Recipe recipe;
  final String heroTag;
  const RecipeScreen({super.key, required this.recipe, required this.heroTag});
  @override
  Widget build(BuildContext context) {
    Widget buttonSection = Container(
      padding: EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buidButtonColumn(Colors.blue, Icons.comment, 'COMMENT'),
          _buidButtonColumn(Colors.blue, Icons.share, 'SHARE'),
        ],
      ),
    );

    Widget titleSection = Container(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Text(
                    recipe.title,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                Text(
                  recipe.user,
                  style: TextStyle(color: Colors.grey[500], fontSize: 16),
                ),
              ],
            ),
          ),
          FavoriteIconWidget(),
          FavoriteTextWidget(),
        ],
      ),
    );

    Widget descriptionSection = Container(
      padding: const EdgeInsets.all(32),
      child: Text(recipe.description, softWrap: true),
    );
    return ChangeNotifierProvider(
      create: (context) => FavoriteChangeNotifier(recipe),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.orange,
          centerTitle: true,
          title: Text(
            'Ma recette',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: ListView(
          children: [
            Hero(
              tag: heroTag,
              child: Image.asset(
                recipe.imageUrl,
                width: 600,
                height: 260,
                fit: BoxFit.cover,
              ),
            ),
            titleSection,
            buttonSection,
            descriptionSection,
          ],
        ),
      ),
    );
  }
}

Column _buidButtonColumn(Color color, IconData icon, String label) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
        padding: EdgeInsets.only(bottom: 8),
        child: Icon(icon, color: color),
      ),
      Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: color,
        ),
      ),
    ],
  );
}
