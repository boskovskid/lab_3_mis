import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

// Ги чува омилените рецепти. Има само една инстанца (FavoritesService.instance),
// па сите екрани ја гледаат истата листа.
// ChangeNotifier: кога листата ќе се смени, notifyListeners() ги известува
// сите ListenableBuilder-и да се ре-билдаат (срцата се ажурираат насекаде).
class FavoritesService extends ChangeNotifier {
  FavoritesService._();
  static final FavoritesService instance = FavoritesService._();

  static const String _storageKey = 'favorite_meals';
  final Map<String, Meal> _favorites = {}; // клуч = id на јадењето

  List<Meal> get favorites => _favorites.values.toList();
  int get count => _favorites.length;
  bool isFavorite(String mealId) => _favorites.containsKey(mealId);

  // Се повикува еднаш на старт: ги вчитува зачуваните омилени од телефонот
  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getStringList(_storageKey) ?? [];
      for (final item in saved) {
        final meal = Meal.fromJson(json.decode(item));
        _favorites[meal.id] = meal;
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Не можам да ги вчитам омилените: $e');
    }
  }

  // Додај ако не е омилен, отстрани ако веќе е
  Future<void> toggle(Meal meal) async {
    if (isFavorite(meal.id)) {
      _favorites.remove(meal.id);
    } else {
      _favorites[meal.id] = meal;
    }
    notifyListeners();
    await _save();
  }

  // Ги зачувува како листа од JSON стрингови (shared_preferences чува само прости типови)
  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _storageKey,
      _favorites.values.map((meal) => json.encode(meal.toJson())).toList(),
    );
  }
}
