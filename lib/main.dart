import 'package:flutter/material.dart';
import 'screens/categories_screen.dart';
import 'screens/random_meal_screen.dart';
import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'services/notification_service.dart';
import 'services/api_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize notification service
  final notificationService = NotificationService();
  await notificationService.init();

  // Schedule repeating notification every minute
  try {
    final randomMeal = await ApiService.getRandomMeal();
    await notificationService.scheduleRepeatingNotification(randomMeal.name);
    print('Repeating notification scheduled for: ${randomMeal.name}');
  } catch (e) {
    print('Failed to schedule notification: $e');
  }

  runApp(const MyApp());
}

class AppColors {
  static const primary = Color(0xFFFF7043);
  static const secondary = Color(0xFFFFAB91);
  static const background = Color(0xFFFFF2E6);
  static const surface = Color(0xFFF3F3F3);
  static const text = Color(0xFF333333);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: 'Recipes App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        cardColor: AppColors.surface,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: AppColors.text, fontSize: 16),
          titleLarge: TextStyle(
              color: AppColors.text, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.secondary,
        ),
      ),
      home: const HomeScreen(),
      routes: {
        "/categories": (_) => const CategoriesScreen(),
        "/random": (_) => const RandomMealScreen(),
      },
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final NotificationService notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    initNotifications();
  }

  Future<void> initNotifications() async {
    await notificationService.init();

    try {
      // Get a random meal from your ApiService
      final randomMeal = await ApiService.getRandomMeal();

      // Show notification immediately
      await notificationService.showRandomRecipeNotification(randomMeal.name);

      // Schedule repeating notifications every minute
      await notificationService.scheduleRepeatingNotification(randomMeal.name);

      print('Notifications scheduled for: ${randomMeal.name}');
    } catch (e) {
      print('Failed to schedule notification: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show the main Categories screen
    return const CategoriesScreen();
  }
}
