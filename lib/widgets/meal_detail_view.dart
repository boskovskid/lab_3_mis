import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../models/meal_detail.dart';
import 'favorite_button.dart';
import 'ingredient_row.dart';
import 'meal_image.dart';
import 'youtube_button.dart';

class MealDetailView extends StatelessWidget {
  final MealDetail meal;

  const MealDetailView({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AspectRatio(
                aspectRatio: 16 / 10,
                child: MealImage(url: meal.thumbnail),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            meal.name,
                            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                          ),
                        ),
                        FavoriteButton(
                          meal: Meal(id: meal.id, name: meal.name, thumbnail: meal.thumbnail),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        if (meal.category.isNotEmpty)
                          Chip(
                            avatar: const Icon(Icons.restaurant_menu, size: 18),
                            label: Text(meal.category),
                          ),
                        if (meal.area.isNotEmpty)
                          Chip(
                            avatar: const Icon(Icons.public, size: 18),
                            label: Text(meal.area),
                          ),
                      ],
                    ),
                    if (meal.youtubeUrl != null) ...[
                      const SizedBox(height: 12),
                      YoutubeButton(url: meal.youtubeUrl!),
                    ],
                    const SizedBox(height: 24),
                    _sectionTitle(Icons.shopping_basket, 'Состојки (${meal.ingredients.length})'),
                    const SizedBox(height: 8),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Column(
                          children: meal.ingredients
                              .map((ingredient) => IngredientRow(ingredient: ingredient))
                              .toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _sectionTitle(Icons.menu_book, 'Инструкции'),
                    const SizedBox(height: 8),
                    Text(
                      meal.instructions,
                      style: const TextStyle(fontSize: 15.5, height: 1.5),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: Colors.deepOrange),
        const SizedBox(width: 8),
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
