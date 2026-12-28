import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_service.dart';

// Срце за додавање/отстранување од омилени
class FavoriteButton extends StatelessWidget {
  final Meal meal;

  const FavoriteButton({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    final favorites = FavoritesService.instance;
    // Се ре-билда секогаш кога листата на омилени ќе се смени
    return ListenableBuilder(
      listenable: favorites,
      builder: (context, _) {
        final isFavorite = favorites.isFavorite(meal.id);
        return Material(
          color: Colors.white.withValues(alpha: 0.9),
          shape: const CircleBorder(),
          child: IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: isFavorite ? 'Отстрани од омилени' : 'Додај во омилени',
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.grey.shade700,
            ),
            onPressed: () {
              favorites.toggle(meal);
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    duration: const Duration(seconds: 1),
                    content: Text(
                      isFavorite
                          ? '${meal.name} е отстранет од омилени'
                          : '${meal.name} е додаден во омилени ❤️',
                    ),
                  ),
                );
            },
          ),
        );
      },
    );
  }
}
