import 'package:material_ui/material_ui.dart';
import 'package:pizza_resto_v2/data/recipe_box.dart';
import 'package:pizza_resto_v2/route_generator.dart';
import 'package:pizza_resto_v2/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await RecipeBox.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      onGenerateRoute: (settings) => RouteGenerator.generateRoute(settings),
      debugShowCheckedModeBanner: false,
      theme: appTheme,
    );
  }
}
