import 'package:material_ui/material_ui.dart';

import '../services/favorites_service.dart';
import '../widgets/meal_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = FavoritesService.instance;
    return Scaffold(
      appBar: AppBar(title: const Text('Омилени рецепти')),
      // Кога ќе отстраниш рецепт (срцето), листата веднаш се ажурира
      body: ListenableBuilder(
        listenable: favorites,
        builder: (context, _) {
          final meals = favorites.favorites;
          if (meals.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.favorite_border, size: 64, color: Colors.grey.shade400),
                    const SizedBox(height: 12),
                    const Text(
                      'Немаш омилени рецепти.\nПритисни ♡ на некое јадење за да го додадеш тука.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 0.8,
            ),
            itemCount: meals.length,
            itemBuilder: (context, index) => MealCard(meal: meals[index]),
          );
        },
      ),
    );
  }
}
