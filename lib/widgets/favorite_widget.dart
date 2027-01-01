/* import 'package:material_ui/material_ui.dart';
import 'package:pizza_resto_v2/provider/favorite_change_notifier.dart';
import 'package:provider/provider.dart';

class FavoriteIconWidget extends StatefulWidget {
  const FavoriteIconWidget({super.key});

  @override
  State<FavoriteIconWidget> createState() => _FavoriteIconWidgetState();
}

class _FavoriteIconWidgetState extends State<FavoriteIconWidget> {
  bool _isFavorited = true;
  

  void _toggleFavorite(FavoriteChangeNotifier notifier) {
    setState(() {
      if (_isFavorited) {
        _isFavorited = false;
      } else {
        _isFavorited = true;
      }

      notifier.isFavorited = _isFavorited;
    });
  }

  @override
  Widget build(BuildContext context) {
    FavoriteChangeNotifier notifier = Provider.of<FavoriteChangeNotifier>(
      context,
    );
    _isFavorited = notifier.isFavorited;
    return IconButton(
      onPressed: () => _toggleFavorite(notifier),
      icon: _isFavorited ? Icon(Icons.favorite) : Icon(Icons.favorite_border),
      color: Colors.red,
    );
  }
}

class FavoriteTextWidget extends StatefulWidget {
  const FavoriteTextWidget({super.key});

  @override
  State<FavoriteTextWidget> createState() => _FavoriteTextWidgetState();
}

class _FavoriteTextWidgetState extends State<FavoriteTextWidget> {
  @override
  Widget build(BuildContext context) {
    return Consumer<FavoriteChangeNotifier>(
      builder: (context, notifier, _) =>
          Text(notifier.favoriteCount.toString()),
    );
  }
}
 */
import 'package:material_ui/material_ui.dart';
import 'package:pizza_resto_v2/provider/favorite_change_notifier.dart';
import 'package:provider/provider.dart';

class FavoriteIconWidget extends StatelessWidget {
  const FavoriteIconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isFavorited = context.select<FavoriteChangeNotifier, bool>(
      (notifier) => notifier.isFavorited,
    );

    return IconButton(
      onPressed: () {
        final notifier = context.read<FavoriteChangeNotifier>();
        notifier.isFavorited = !isFavorited;
      },
      icon: Icon(isFavorited ? Icons.favorite : Icons.favorite_border),
      color: Colors.red,
    );
  }
}

class FavoriteTextWidget extends StatelessWidget {
  const FavoriteTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoriteChangeNotifier>(
      builder: (context, notifier, _) =>
          Text(notifier.favoriteCount.toString()),
    );
  }
}
