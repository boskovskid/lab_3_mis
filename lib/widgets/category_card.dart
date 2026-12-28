import 'package:material_ui/material_ui.dart';

import '../models/meal_category.dart';
import 'meal_image.dart';

class CategoryCard extends StatelessWidget {
  final MealCategory category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/meals', arguments: category);
      },
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 6),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            Container(
              width: 110,
              height: 110,
              color: Colors.deepOrange.shade50,
              padding: const EdgeInsets.all(8),
              child: MealImage(url: category.thumbnail, fit: BoxFit.contain),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Описот е долг, па прикажуваме само 3 реда (краток опис)
                    Text(
                      category.description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13.5, color: Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Icon(Icons.chevron_right, color: Colors.deepOrange.shade300),
            ),
          ],
        ),
      ),
    );
  }
}
