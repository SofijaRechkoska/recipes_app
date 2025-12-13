import 'package:flutter/material.dart';
import '../services/api_service.dart';

class MealDetailScreen extends StatefulWidget {
  final String id;
  const MealDetailScreen({required this.id, super.key});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  dynamic meal;

  @override
  void initState() {
    super.initState();
    loadMeal();
  }

  void loadMeal() async {
    meal = await ApiService.getMealDetail(widget.id);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (meal == null) return const Center(child: CircularProgressIndicator());

    return Scaffold(
      appBar: AppBar(title: Text(meal.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(meal.thumbnail),
            const SizedBox(height: 12),
            const Text("Ingredients:", style: TextStyle(fontSize: 20)),
            ...meal.ingredients.map((i) => Text("• $i")),
            const SizedBox(height: 12),
            const Text("Instructions:", style: TextStyle(fontSize: 20)),
            Text(meal.instructions),
            const SizedBox(height: 12),
            if (meal.youtube.isNotEmpty)
              TextButton(
                child: const Text("YouTube video"),
                onPressed: () {
                  // open YouTube
                },
              ),
          ],
        ),
      ),
    );
  }
}
