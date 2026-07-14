
class Recipe {
  final String name;
  final int time;
  final String difficulty;
  final List<Ingredient> ingredients;
  final List<Step> steps;

  const Recipe({
    required this.name,
    required this.time,
    required this.difficulty,
    required this.ingredients,
    required this.steps,
  });

factory Recipe.fromJson(Map<String, dynamic> json) {
  return Recipe(
    name: json['name'],
    time: json['time'],
    difficulty: json['difficulty'],
    ingredients: (json['ingredients'] as List)
        .map((ingredient) => Ingredient.fromJson(ingredient))
        .toList(),
    steps: (json['steps'] as List)
        .map((step) => Step.fromJson(step))
        .toList(),
  );
  }
}

class Ingredient {
  final String name;
  final double amount;
  final String unit;
  final String? preparation;

  const Ingredient({
    required this.name,
    required this.amount,
    required this.unit,
    this.preparation,
  });

factory Ingredient.fromJson(Map<String, dynamic>json) {
  return Ingredient(
      name: json['name'],
      amount: (json['amount'] as num).toDouble(),
      unit: json ['unit'],
      preparation: json ['preparation'],
    );
    }
}
// Musím ještě dopsat classu step, vytvořit konstrukotr a namapovat json. 
// order, instruction, duration, temp, tip 

class Step {
  final int order;
  final String instruction;
  final int? duration;
  final String? temp;
  final String? tip;

  const Step({
    required this.order,
    required this.instruction,
    this.duration,
    this.temp,
    this.tip,
    });

  factory Step.fromJson(Map<String, dynamic> json) {
    return Step(
      order: json ['order'],
      instruction: json ['instruction'],
      duration: json ['duration'],
      temp: json ['temp'],
      tip: json ['tip'],
    );
    }
}