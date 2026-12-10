
import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final MealApi api = MealApi();
  final TextEditingController searchController =
      TextEditingController();

  List<Meal> meals = [];
  bool isLoading = false;
  String? errorMessage;
  bool hasSearched = false;

  Future<void> searchMeals() async {
    final query = searchController.text.trim();

    if (query.isEmpty) {
      setState(() {
        meals = [];
        errorMessage = 'Please enter a recipe name.';
        hasSearched = false;
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
      hasSearched = true;
    });

    try {
      final results = await api.searchMeals(query);

      if (!mounted) return;

      setState(() {
        meals = results;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = 'Unable to search recipes. Please try again.';
      });
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Recipes'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    decoration: const InputDecoration(
                      hintText: 'Enter recipe name...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => searchMeals(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: isLoading ? null : searchMeals,
                  child: const Text('Search'),
                ),
              ],
            ),
          ),

          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : errorMessage != null
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            errorMessage!,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    : !hasSearched
                        ? const Center(
                            child: Text(
                              'Search for your favorite recipes',
                            ),
                          )
                        : meals.isEmpty
                            ? const Center(
                                child: Text(
                                  'No recipes found. Try another name.',
                                ),
                              )
                            : ListView.builder(
                                itemCount: meals.length,
                                itemBuilder: (context, index) {
                                  final meal = meals[index];

                                  return MealCard(
                                    meal: meal,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              MealDetailScreen(
                                            meal: meal,
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
          ),
        ],
      ),
    );
  }
}
