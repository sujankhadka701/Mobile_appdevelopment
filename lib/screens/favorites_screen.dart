
import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final MealApi _mealApi = MealApi();
  final FavoritesStorage _favoritesStorage = FavoritesStorage();

  List<Meal> _favoriteMeals = [];

  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  // Load saved favorite meals from local storage.
  Future<void> _loadFavorites() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Get saved meal IDs from SharedPreferences.
      final favoriteIds =
          await _favoritesStorage.getFavoriteIds();

      // If there are no saved favorites, show empty screen.
      if (favoriteIds.isEmpty) {
        if (!mounted) return;

        setState(() {
          _favoriteMeals = [];
          _isLoading = false;
        });

        return;
      }

      // Fetch all favorite meal details concurrently.
      final results = await Future.wait(
        favoriteIds.map(
          (id) => _mealApi.fetchMealDetails(id),
        ),
      );

      // Keep only successfully loaded meals.
      final meals = results.whereType<Meal>().toList();

      if (!mounted) return;

      setState(() {
        _favoriteMeals = meals;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _errorMessage =
            'Unable to load favorites. Please try again.';
        _isLoading = false;
      });
    }
  }

  // Remove a meal from favorites.
  Future<void> _removeFavorite(Meal meal) async {
    try {
      await _favoritesStorage.removeFavorite(meal.id);

      if (!mounted) return;

      setState(() {
        _favoriteMeals.removeWhere(
          (item) => item.id == meal.id,
        );
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Removed from favorites.'),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to remove favorite.'),
        ),
      );
    }
  }

  // Open the selected meal detail screen.
  void _openMeal(Meal meal) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MealDetailScreen(
          mealId: meal.id,
        ),
      ),
    ).then((_) {
      _loadFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Refresh favorites',
            onPressed: _loadFavorites,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  // Display loading, error, empty, or favorites content.
  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                size: 55,
                color: Colors.grey,
              ),
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: _loadFavorites,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (_favoriteMeals.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.favorite_border,
              size: 65,
              color: Colors.grey,
            ),
            SizedBox(height: 12),
            Text(
              'No favorite recipes yet!',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 6),
            Text('Add recipes to see them here.'),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadFavorites,
      child: GridView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(12),
        itemCount: _favoriteMeals.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.85,
        ),
        itemBuilder: (context, index) {
          final meal = _favoriteMeals[index];

          return MealCard(
            meal: meal,
            isFavorite: true,
            onTap: () => _openMeal(meal),
            onFavoriteTap: () => _removeFavorite(meal),
          );
        },
      ),
    );
  }
}
