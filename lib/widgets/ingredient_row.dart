import 'package:material_ui/material_ui.dart';

import '../models/meal_detail.dart';

class IngredientRow extends StatelessWidget {
  final Ingredient ingredient;

  const IngredientRow({super.key, required this.ingredient});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 8, color: Colors.deepOrange),
          const SizedBox(width: 10),
          Expanded(
            child: Text(ingredient.name, style: const TextStyle(fontSize: 15)),
          ),
          const SizedBox(width: 12),
          Text(
            ingredient.measure,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
