import 'package:material_ui/material_ui.dart';

import '../services/favorites_service.dart';

// Копче во AppBar што го отвора екранот со омилени, со бројка (Badge)
class FavoritesAppBarButton extends StatelessWidget {
  const FavoritesAppBarButton({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = FavoritesService.instance;
    return ListenableBuilder(
      listenable: favorites,
      builder: (context, _) {
        return IconButton(
          tooltip: 'Омилени рецепти',
          icon: Badge(
            isLabelVisible: favorites.count > 0,
            label: Text('${favorites.count}'),
            child: const Icon(Icons.favorite),
          ),
          onPressed: () {
            Navigator.pushNamed(context, '/favorites');
          },
        );
      },
    );
  }
}
