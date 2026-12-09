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

  Future<void> _loadFavorites() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final favoriteIds = await _favoritesStorage.getFavoriteIds();

      final List<Meal> meals = [];

      for (final id in favoriteIds) {
        final meal = await _mealApi.fetchMealDetails(id);

        if (meal != null) {
          meals.add(meal);
        }
      }

      if (!mounted) return;

      setState(() {
        _favoriteMeals = meals;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _errorMessage = 'Unable to load favorites. Please try again.';
        _isLoading = false;
      });
    }
  }

  Future<void> _removeFavorite(Meal meal) async {
    try {
      await _favoritesStorage.removeFavorite(meal.id);

      if (!mounted) return;

      setState(() {
        _favoriteMeals.removeWhere((item) => item.id == meal.id);
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Removed from favorites.')));
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to remove favorite.')),
      );
    }
  }

  void _openMeal(Meal meal) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MealDetailScreen(mealId: meal.id),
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
            onPressed: _loadFavorites,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_errorMessage!),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _loadFavorites,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (_favoriteMeals.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite_border, size: 65, color: Colors.grey),
            SizedBox(height: 12),
            Text('No favorite recipes yet!', style: TextStyle(fontSize: 18)),
            SizedBox(height: 6),
            Text('Add recipes to see them here.'),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _favoriteMeals.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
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
    );
  }
}
