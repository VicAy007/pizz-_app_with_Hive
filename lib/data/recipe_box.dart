
import 'package:path_provider/path_provider.dart';
import 'package:pizza_resto_v2/models/recipe.dart';
import 'package:hive/hive.dart';

class RecipeBox {
  RecipeBox._();

  static final RecipeBox instance = RecipeBox._();
  static Box<Recipe>? box;
  static Object? lastError;

  static Future<void> init() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      Hive.init(dir.path);

      const int recipeTypeId = 0;

      if (!Hive.isAdapterRegistered(recipeTypeId)) {
        Hive.registerAdapter(RecipeAdapter());
      }

      box = await Hive.openBox<Recipe>('recipeBox');

      // Restaurer les recettes si la Box est vide.
      await instance.seedDefaultRecipes();

      lastError = null;
    } catch (e) {
      lastError = e;
      rethrow;
    }
  }

  final List<Recipe> defaultRecipes = [
    Recipe(
      'Pizza facile',
      'Par Victor Emmanuel AYA',
      'assets/bg_image.jpg',
      "1. Diviser la pâte en pâtons et abaisser chacun en un disque d'environ 25 cm de diamètre.\n\n2. Garnir seulement la moitié du disque avec ricotta, jambon, mozzarella et poivre.\n\n3. Replier l'autre moitié par-dessus, souder les bords et cuire 12 à 15 minutes à 230 °C.",
      true,
      66,
    ),
    Recipe(
      'Pizza moyenne',
      'Par Chef. Robberts',
      'assets/bg_image1.jpg',
      "1. Préparer la pâte à pizza et la laisser lever jusqu'à ce qu'elle double de volume.\n\n2. Étaler finement la pâte, napper de sauce tomate puis ajouter la mozzarella et quelques feuilles de basilic.\n\n3. Enfourner à four très chaud (environ 250 °C) pendant 8 à 10 minutes jusqu'à ce que le fromage bouillonne et que les bords soient dorés.",
      false,
      34,
    ),
    Recipe(
      'Pizza Américaine',
      'By Oral Messi',
      'assets/pizza.jpg',
      "1. Étaler la pâte sur une plaque huilée et répartir une fine couche de crème ou de sauce tomate.\n\n2. Disposer en couches équilibrées la mozzarella, le gorgonzola, le parmesan râpé et le chèvre.\n\n3. Cuire 10 à 12 minutes à 240 °C jusqu'à obtenir une croûte croustillante et un cœur fondant.",
      true,
      40,
    ),
    Recipe(
      'Pizza Large',
      'Par Cyril Lignac',
      'assets/pizza3.jpg',
      "1. Diviser la pâte en pâtons et abaisser chacun en un disque d'environ 25 cm de diamètre.\n\n2. Garnir seulement la moitié du disque avec ricotta, jambon, mozzarella et poivre.\n\n3. Replier l'autre moitié par-dessus, souder les bords et cuire 12 à 15 minutes à 230 °C.",
      true,
      50,
    ),
    Recipe(
      'Crêpe au chocolat',
      'Par Chef Cyril Hanouna',
      'assets/bg_crepe.jpg',
      "1. Diviser la pâte en pâtons et abaisser chacun en un disque d'environ 25 cm de diamètre.\n\n2. Garnir seulement la moitié du disque avec ricotta, jambon, mozzarella et poivre.\n\n3. Replier l'autre moitié par-dessus, souder les bords et cuire 12 à 15 minutes à 230 °C.",
      false,
      37,
    ),
    Recipe(
      'Poulet',
      'Par Babin Divesse',
      'assets/bg_poulet.jpg',
      "1. Diviser la pâte en pâtons et abaisser chacun en un disque d'environ 25 cm de diamètre.\n\n2. Garnir seulement la moitié du disque avec ricotta, jambon, mozzarella et poivre.\n\n3. Replier l'autre moitié par-dessus, souder les bords et cuire 12 à 15 minutes à 230 °C.",
      false,
      37,
    ),
    Recipe(
      'Haricots verts',
      'Par Leine Colombe',
      'assets/bg_haricot.jpg',
      "1. Diviser la pâte en pâtons et abaisser chacun en un disque d'environ 25 cm de diamètre.\n\n2. Garnir seulement la moitié du disque avec ricotta, jambon, mozzarella et poivre.\n\n3. Replier l'autre moitié par-dessus, souder les bords et cuire 12 à 15 minutes à 230 °C.",
      false,
      37,
    ),
  ];

  // Réinitialisation automatique des recettes par défaut.
  Future<void> seedDefaultRecipes() async {
    final currentBox = box;

    if (currentBox == null) return;

    if (currentBox.isEmpty) {
      for (final recipe in defaultRecipes) {
        await currentBox.put(recipe.title, recipe);
      }
    }
  }
}
