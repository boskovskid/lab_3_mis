import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import 'favorite_button.dart';
import 'meal_image.dart';

class MealCard extends StatelessWidget {
  final Meal meal;

  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/meal', arguments: meal.id);
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              // Stack: срцето стои над сликата, во горниот десен агол
              child: Stack(
                fit: StackFit.expand,
                children: [
                  MealImage(url: meal.thumbnail),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: FavoriteButton(meal: meal),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                meal.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
