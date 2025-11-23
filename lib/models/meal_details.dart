class MealDetails {
  final String id;
  final String name;
  final String instructions;
  final String thumbnail;
  final String youtube;
  final List<String> ingredients;

  MealDetails({
    required this.id,
    required this.name,
    required this.instructions,
    required this.thumbnail,
    required this.youtube,
    required this.ingredients,
  });

  factory MealDetails.fromJson(Map<String, dynamic> json) {
    List<String> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null &&
          ingredient.toString().isNotEmpty &&
          ingredient.toString().trim() != '') {
        ingredients.add("$ingredient - $measure");
      }
    }

    return MealDetails(
      id: json['idMeal'],
      name: json['strMeal'],
      instructions: json['strInstructions'],
      thumbnail: json['strMealThumb'],
      youtube: json['strYoutube'] ?? "",
      ingredients: ingredients,
    );
  }
}
