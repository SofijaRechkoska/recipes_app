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
    load();
  }

  void load() async {
    meal = await ApiService.getMealDetail(widget.id);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (meal == null) return Center(child: CircularProgressIndicator());

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        title: Text(meal.name, style: const TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(meal.thumbnail),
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
            Text(
              "Instructions:",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            Text(meal.instructions),
            SizedBox(height: 12),
            if (meal.youtube.isNotEmpty)
              TextButton(
                child: Text("YouTube video"),
                onPressed: () {
                  // open youtube
                },
              ),
          ],
        ),
      ),
    );
  }
}
