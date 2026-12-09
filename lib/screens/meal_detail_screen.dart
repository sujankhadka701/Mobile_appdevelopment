import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({super.key, required this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _mealApi = MealApi();
  final FavoritesStorage _favoritesStorage = FavoritesStorage();

  Meal? _meal;
  bool _isLoading = true;
  bool _isFavorite = false;
  bool _isSavingFavorite = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadMealDetails();
  }

  Future<void> _loadMealDetails() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final meal = await _mealApi.fetchMealDetails(widget.mealId);
      final isFavorite = await _favoritesStorage.isFavorite(widget.mealId);

      if (!mounted) return;

      setState(() {
        _meal = meal;
        _isFavorite = isFavorite;
        _isLoading = false;

        if (meal == null) {
          _errorMessage = 'Recipe not found.';
        }
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _errorMessage = 'Unable to load recipe details.';
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    if (_isSavingFavorite) return;

    setState(() {
      _isSavingFavorite = true;
    });

    try {
      if (_isFavorite) {
        await _favoritesStorage.removeFavorite(widget.mealId);
      } else {
        await _favoritesStorage.addFavorite(widget.mealId);
      }

      if (!mounted) return;

      setState(() {
        _isFavorite = !_isFavorite;
        _isSavingFavorite = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isFavorite ? 'Added to favorites!' : 'Removed from favorites!',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isSavingFavorite = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to update favorites.')),
      );
    }
  }

  Future<void> _openYoutube() async {
    final url = Uri.tryParse(_meal?.youtubeUrl ?? '');

    if (url == null ||
        (url.scheme != 'https' && url.scheme != 'http') ||
        url.host.isEmpty) {
      return;
    }

    try {
      final launched = await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Unable to open YouTube link.')),
        );
      }
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open YouTube link.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details'),
        actions: [
          if (!_isLoading && _meal != null)
            IconButton(
              onPressed: _isSavingFavorite ? null : _toggleFavorite,
              icon: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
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

    if (_errorMessage != null || _meal == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_errorMessage ?? 'Recipe not found.'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _loadMealDetails,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final meal = _meal!;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            meal.imageUrl,
            width: double.infinity,
            height: 250,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const SizedBox(
                height: 250,
                child: Center(child: Icon(Icons.restaurant, size: 60)),
              );
            },
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal.name,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  'Category: ${meal.category}',
                  style: const TextStyle(fontSize: 15),
                ),

                Text(
                  'Area: ${meal.area}',
                  style: const TextStyle(fontSize: 15),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Ingredients',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                ...meal.ingredients.map(
                  (ingredient) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                          size: 19,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(ingredient)),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Instructions',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                Text(
                  meal.instructions.isEmpty
                      ? 'No instructions available.'
                      : meal.instructions,
                  style: const TextStyle(fontSize: 16, height: 1.6),
                ),

                if (meal.youtubeUrl.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _openYoutube,
                      icon: const Icon(Icons.play_circle_fill),
                      label: const Text('Watch Cooking Video'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
