
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  // 1. Fetch all meal categories
  Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('$baseUrl/categories.php');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List categories = data['categories'] ?? [];

      return categories
          .map((json) => Category.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  // 2. Fetch meals by category
  Future<List<Meal>> fetchMealsByCategory(
      String category) async {
    final url = Uri.parse(
      '$baseUrl/filter.php?c=${Uri.encodeComponent(category)}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List meals = data['meals'] ?? [];

      return meals
          .map((json) => Meal.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to load meals');
    }
  }

  // 3. Fetch complete details of one meal
  Future<Meal?> fetchMealDetails(String mealId) async {
    final url = Uri.parse(
      '$baseUrl/lookup.php?i=${Uri.encodeComponent(mealId)}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List? meals = data['meals'];

      if (meals == null || meals.isEmpty) {
        return null;
      }

      return Meal.fromJson(meals[0]);
    } else {
      throw Exception('Failed to load meal details');
    }
  }

  // 4. Search meals by name
  Future<List<Meal>> searchMeals(String query) async {
    if (query.trim().isEmpty) {
      return [];
    }

    final url = Uri.parse(
      '$baseUrl/search.php?s=${Uri.encodeComponent(query.trim())}',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List meals = data['meals'] ?? [];

      return meals
          .map((json) => Meal.fromJson(json))
          .toList();
    } else {
      throw Exception('Failed to search meals');
    }
  }

  // 5. Fetch a random meal (Bonus feature)
  Future<Meal?> fetchRandomMeal() async {
    final url = Uri.parse('$baseUrl/random.php');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List? meals = data['meals'];

      if (meals == null || meals.isEmpty) {
        return null;
      }

      return Meal.fromJson(meals[0]);
    } else {
      throw Exception('Failed to load random meal');
    }
  }
}
