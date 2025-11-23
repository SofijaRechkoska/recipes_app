import 'package:flutter/material.dart';
import '../services/api_service.dart';

class RandomMealScreen extends StatefulWidget {
  const RandomMealScreen({super.key});

  @override
  State<RandomMealScreen> createState() => _RandomMealScreenState();
}

class _RandomMealScreenState extends State<RandomMealScreen> {
  dynamic meal;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    meal = await ApiService.getRandomMeal();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (meal == null) return Center(child: CircularProgressIndicator());

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: const Text("Random recipe", style: TextStyle(color: Colors.white)),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Image.network(meal.thumbnail),
            Text(meal.name, style: TextStyle(fontSize: 24)),
            SizedBox(height: 12),
            Text(
              "Ingredients:",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            ...meal.ingredients.map((i) => Text("• $i")),
            SizedBox(height: 12),
            Text(meal.instructions),
          ],
        ),
      ),
    );
  }
}
