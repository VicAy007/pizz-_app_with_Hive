import 'package:material_ui/material_ui.dart';
import 'package:pizza_resto_v2/screens/recipe_form_screen.dart';
import 'package:pizza_resto_v2/screens/recipe_list_screen.dart';
import 'package:pizza_resto_v2/screens/recipe_screen.dart';
import 'package:pizza_resto_v2/models/recipe.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (context) => RecipeListScreen());
      case '/recipe':
        final args = settings.arguments as Map<String, dynamic>;
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => RecipeScreen(
            recipe: args['recipe'] as Recipe,
            heroTag: args['heroTag'] as String,
          ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            animation = CurvedAnimation(curve: Curves.ease, parent: animation);
            return FadeTransition(opacity: animation, child: child);
          },
        );
      case '/newRecipe':
        return MaterialPageRoute(builder: (context) => RecipeFormScreen());
      default:
        return MaterialPageRoute(
          builder: ((context) => Scaffold(
            appBar: AppBar(title: Text('Error'), centerTitle: true),
            body: Center(child: Text('Page not found')),
          )),
        );
    }
  }
}
