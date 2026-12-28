import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart' show debugPrint;

import '../models/meal.dart';
import '../models/meal_category.dart';
import '../models/meal_detail.dart';

class ApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<Map<String, dynamic>> _get(String path) async {
    debugPrint('API → $path');
    final response = await http
        .get(Uri.parse('$_baseUrl/$path'))
        .timeout(const Duration(seconds: 15));
    debugPrint('API ← $path (${response.statusCode})');
    if (response.statusCode != 200) {
      throw Exception('Грешка од серверот: ${response.statusCode}');
    }
    return json.decode(response.body) as Map<String, dynamic>;
  }

  Future<List<MealCategory>> getCategories() async {
    final data = await _get('categories.php');
    final list = data['categories'] as List<dynamic>? ?? [];
    return list.map((item) => MealCategory.fromJson(item)).toList();
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    final data = await _get('filter.php?c=${Uri.encodeQueryComponent(category)}');
    final list = data['meals'] as List<dynamic>? ?? [];
    return list.map((item) => Meal.fromJson(item)).toList();
  }

  Future<List<Meal>> searchMealsInCategory(String query, String category) async {
    final data = await _get('search.php?s=${Uri.encodeQueryComponent(query)}');
    final list = data['meals'] as List<dynamic>? ?? [];
    return list
        .where((item) => item['strCategory'] == category)
        .map((item) => Meal.fromJson(item))
        .toList();
  }

  Future<MealDetail?> getMealDetail(String id) async {
    final data = await _get('lookup.php?i=$id');
    final list = data['meals'] as List<dynamic>?;
    if (list == null || list.isEmpty) return null;
    return MealDetail.fromJson(list.first);
  }

  Future<MealDetail> getRandomMeal() async {
    final data = await _get('random.php');
    final list = data['meals'] as List<dynamic>;
    return MealDetail.fromJson(list.first);
  }
}
