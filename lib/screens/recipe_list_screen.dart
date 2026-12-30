import 'package:hive_flutter/hive_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pizza_resto_v2/data/recipe_box.dart';
import 'package:pizza_resto_v2/models/recipe.dart';
import 'package:pizza_resto_v2/widgets/recipe_item_widget.dart';

class RecipeListScreen extends StatefulWidget {
  const RecipeListScreen({super.key});

  @override
  State<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
  Widget _buildDismissBackground({required Alignment alignment}) {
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

  @override
  Widget build(BuildContext context) {
    final Box<Recipe>? box = RecipeBox.box;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Mes recettes'),
        animateColor: true,
      ),
      body: box == null
          ? const Center(child: CircularProgressIndicator())
          : ValueListenableBuilder<Box<Recipe>>(
              valueListenable: box.listenable(),
              builder: (context, Box<Recipe> items, _) {
                final List<String> keys = items.keys.cast<String>().toList();

                if (keys.isEmpty) {
                  return const Center(child: Text('Aucune recette'));
                }

                return ListView.builder(
                  itemCount: keys.length,
                  itemBuilder: (context, index) {
                    final String key = keys[index];
                    final Recipe? recipe = items.get(key);
                    if (recipe == null) {
                      return const SizedBox.shrink();
                    }

                    return Dismissible(
                      key: ValueKey(key),
                      direction: DismissDirection.horizontal,
                      background: _buildDismissBackground(
                        alignment: Alignment.centerLeft,
                      ),
                      secondaryBackground: _buildDismissBackground(
                        alignment: Alignment.centerRight,
                      ),
                      onDismissed: (direction) async {
                        await items.delete(key);

                        if (!context.mounted) return;
                        final messenger = ScaffoldMessenger.of(context);
                        messenger.clearSnackBars();
                        messenger.showSnackBar(
                          SnackBar(
                            content: Text('${recipe.title} supprimé(e)'),
                          ),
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
