  import 'package:cookingmamaai/widget/common/AppBar.dart';
  import 'package:cookingmamaai/widget/common/AppCard.dart';
  import 'package:cookingmamaai/widget/common/AppColors.dart';
  import 'package:cookingmamaai/services/recipe_service.dart';
  import 'package:flutter/material.dart';
  import '../models/recipe.dart';

  class HomeScreen extends StatefulWidget {
    const HomeScreen({super.key});

    @override
    State<HomeScreen> createState() => _HomeScreenState();
  }

  class _HomeScreenState extends State<HomeScreen> {
    final TextEditingController ingredientsController = TextEditingController();
    final RecipeService recipeService = RecipeService();

    Recipe? recipe;
    
    bool isLoading = false;
    
    Color getTimeColor(int time) {
      if (time < 30) {
        return AppColors.success;
      }

      if (time < 90) {
        return AppColors.warning;
      }

      return AppColors.danger;
    }

    Color getDifficultColor (String difficulty) {
      // The backend may answer in Czech or in English.
      switch (difficulty.trim().toLowerCase()) {
        case 'easy':
        case 'low':
        case 'nízká':
        case 'nizká':
          return AppColors.success;
        case 'hard':
        case 'high':
        case 'vysoká':
          return AppColors.danger;
        default:
          return AppColors.warning;
      }
    }
    
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: const VarilkaAppBar(),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/varilka.png',
                    height: 250,
                  ),
                ),
                const Text(
                  'Not sure what to cook today?',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Leave it to Varilka. Enter what you have at home and we will come up with something.',
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 40),

                TextField(
                  controller: ingredientsController,
                  maxLines: 5,
                  decoration: const InputDecoration(
                    hintText: "e.g. chicken, onion, cucumber, egg",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 16),

                ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () async {
                          
                          if (ingredientsController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Enter at least one ingredient'),
                              ),
                            );
                            return;
                          }

                          setState(() {
                            isLoading = true;
                          });

                          final generatedRecipe =
                            await recipeService.getRecipe(ingredientsController.text);

                          setState(() {
                            recipe = generatedRecipe;
                            isLoading = false;
                          });
                        },
                  child: Text(
                    isLoading
                        ? 'Creating a recipe...'
                        : 'Suggest something',
                  ),
                ),
                if (recipe != null) ...[
                    
                    const SizedBox(height: 30),
                    AppCard(
                      child: Column(
                        children: [
                          Text(
                            recipe!.name,
                            style:const  TextStyle(
                              fontSize: 20,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Row(
                            children: [
                              Expanded(
                                child: AppCard(
                                  color: getTimeColor(recipe!.time),
                                  child: Text("${recipe!.time} min"),
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: AppCard(
                                  color: getDifficultColor(recipe!.difficulty),
                                  child: Text(recipe!.difficulty),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            "Ingredients",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 12),

                          ...recipe!.ingredients.map(
                            (ingredient) => Text(
                              "• ${ingredient.amount} ${ingredient.unit} ${ingredient.name}",
                            ),
                          ),
                        ],
                      ),
                    ),
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Steps",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        ...recipe!.steps.map(
                          (step) => Text(
                            "${step.order}. ${step.instruction}",
                          ),
                        ),
                      ],
                    ),
                  ),
                    const SizedBox(height:500)
                  ] 
                ],
            ),
          ),
        ),
      );
    }
  }

                    