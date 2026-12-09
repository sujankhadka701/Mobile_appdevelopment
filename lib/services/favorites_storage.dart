import 'package:shared_preferences/shared_preferences.dart';

class FavoritesStorage {
  static const String _favoritesKey = 'favorite_meal_ids';

  // Get all saved favorite meal IDs
  Future<List<String>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(_favoritesKey) ?? [];
  }

  // Save favorite meal IDs
  Future<void> saveFavoriteIds(List<String> ids) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(_favoritesKey, ids);
  }

  // Add a meal to favorites
  Future<void> addFavorite(String mealId) async {
    final ids = await getFavoriteIds();

    if (!ids.contains(mealId)) {
      ids.add(mealId);
      await saveFavoriteIds(ids);
    }
  }

  // Remove a meal from favorites
  Future<void> removeFavorite(String mealId) async {
    final ids = await getFavoriteIds();

    ids.remove(mealId);
    await saveFavoriteIds(ids);
  }

  // Check if a meal is already a favorite
  Future<bool> isFavorite(String mealId) async {
    final ids = await getFavoriteIds();

    return ids.contains(mealId);
  }
}
