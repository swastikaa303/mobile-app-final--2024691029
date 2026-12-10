
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesStorage storage = FavoritesStorage();
  final MealApi api = MealApi();

  List<Meal> favoriteMeals = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final favoriteIds = await storage.getFavorites();

      final results = await Future.wait(
        favoriteIds.map((id) => api.getMealDetails(id)),
      );

      if (!mounted) return;

      setState(() {
        favoriteMeals = results.whereType<Meal>().toList();
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = 'Could not load favorites. Please try again.';
      });
    }
  }

  Future<void> removeFavorite(String mealId) async {
    await storage.removeFavorite(mealId);

    if (!mounted) return;

    setState(() {
      favoriteMeals.removeWhere((meal) => meal.id == mealId);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Removed from favorites'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
        actions: [
          IconButton(
            onPressed: loadFavorites,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh favorites',
          ),
        ],
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : errorMessage != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(errorMessage!),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: loadFavorites,
                        child: const Text('Try Again'),
                      ),
                    ],
                  ),
                )
              : favoriteMeals.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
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
                          Text('Tap the heart on a recipe to save it.'),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: favoriteMeals.length,
                      itemBuilder: (context, index) {
                        final meal = favoriteMeals[index];

                        return Dismissible(
                          key: ValueKey(meal.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            color: Colors.red,
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),
                          onDismissed: (_) {
                            removeFavorite(meal.id);
                          },
                          child: MealCard(
                            meal: meal,
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      MealDetailScreen(meal: meal),
                                ),
                              );

                              if (mounted) {
                                loadFavorites();
                              }
                            },
                          ),
                        );
                      },
                    ),
    );
  }
}
