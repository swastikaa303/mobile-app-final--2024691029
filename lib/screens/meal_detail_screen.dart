import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_storage.dart';

class MealDetailScreen extends StatefulWidget {
  final Meal meal;

  const MealDetailScreen({super.key, required this.meal});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi api = MealApi();
  final FavoritesStorage storage = FavoritesStorage();

  late Future<Meal?> mealFuture;
  bool isFavorite = false;
  bool favoriteLoaded = false;

  @override
  void initState() {
    super.initState();
    mealFuture = api.getMealDetails(widget.meal.id);
    loadFavorite();
  }

  Future<void> loadFavorite() async {
    final result = await storage.isFavorite(widget.meal.id);

    if (!mounted) return;

    setState(() {
      isFavorite = result;
      favoriteLoaded = true;
    });
  }

  Future<void> toggleFavorite() async {
    if (isFavorite) {
      await storage.removeFavorite(widget.meal.id);
    } else {
      await storage.addFavorite(widget.meal.id);
    }

    if (!mounted) return;

    setState(() {
      isFavorite = !isFavorite;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavorite ? 'Added to favorites' : 'Removed from favorites',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details'),
        actions: [
          IconButton(
            onPressed: favoriteLoaded ? toggleFavorite : null,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : null,
            ),
          ),
        ],
      ),
      body: FutureBuilder<Meal?>(
        future: mealFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Could not load recipe details.'),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        mealFuture = api.getMealDetails(widget.meal.id);
                      });
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final meal = snapshot.data;

          if (meal == null) {
            return const Center(child: Text('Recipe not found.'));
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  meal.imageUrl,
                  height: 230,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const SizedBox(
                      height: 230,
                      child: Icon(Icons.restaurant, size: 60),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),

              Text(meal.name, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),

              Text('Category: ${meal.category}'),
              Text('Area: ${meal.area}'),

              const SizedBox(height: 24),
              Text(
                'Ingredients',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),

              ...List.generate(
                meal.ingredients.length,
                (index) => ListTile(
                  dense: true,
                  leading: const Icon(Icons.check_circle_outline),
                  title: Text(meal.ingredients[index]),
                  trailing: Text(
                    index < meal.measures.length ? meal.measures[index] : '',
                  ),
                ),
              ),

              const SizedBox(height: 20),
              Text(
                'Instructions',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),

              Text(
                meal.instructions.isEmpty
                    ? 'No instructions available.'
                    : meal.instructions,
                style: const TextStyle(fontSize: 15, height: 1.6),
              ),
            ],
          );
        },
      ),
    );
  }
}
