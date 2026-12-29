import 'package:material_ui/material_ui.dart';
import 'package:pizza_resto_v2/data/recipe_box.dart';
import 'package:pizza_resto_v2/widgets/recipe_item_widget.dart';
import 'package:hive_flutter/hive_flutter.dart';

class RecipeListScreen extends StatefulWidget {
  const RecipeListScreen({super.key});

  @override
  State<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
  @override
  Widget build(BuildContext context) {
    Widget buildDismissBackground({required Alignment alignment}) {
      return Container(
        alignment: alignment,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade600,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete, color: Colors.white, size: 28),
      );
    }

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Mes recettes'),
        animateColor: true,
      ),
      body: ValueListenableBuilder(
        valueListenable: RecipeBox.box!.listenable(),
        builder: (context, Box items, _) {
          List<String> keys = items.keys.cast<String>().toList();

          return ListView.builder(
            itemCount: keys.length,
            itemBuilder: (context, index) {
              final recipe = items.get(keys[index]);
              return Dismissible(
                key: ValueKey(recipe.title),
                direction: DismissDirection.horizontal,
                background: buildDismissBackground(
                  alignment: Alignment.centerLeft,
                ),
                secondaryBackground: buildDismissBackground(
                  alignment: Alignment.centerRight,
                ),
                onDismissed: (direction) async {
                  setState(() {
                    RecipeBox.box!.delete(recipe.key());
                  });

                  if (!context.mounted) return;
                  final messenger = ScaffoldMessenger.of(context);
                  messenger.clearSnackBars();
                  messenger.showSnackBar(
                    SnackBar(content: Text('${recipe.title} supprimé(e)')),
                  );
                },
                child: RecipeItemWidget(recipe: recipe),
              );
            },
          );
        },
      ),
    );
  }
}
