import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/recipe.dart';

class RecipeService {
  Future<Recipe> getRecipe(String ingredients) async {
    final response = await Supabase.instance.client.functions.invoke(
      'generateRecipe',
      body: {
        'ingredients': ingredients,
      },
    );
  print(response.data);

print(response.data.runtimeType);
  print(response.data);
  final recipe = Recipe.fromJson(response.data);
  print(recipe.name);
  return recipe;
  }
}