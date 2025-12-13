import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;

class NotificationService {
  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    final InitializationSettings initSettings =
        InitializationSettings(android: androidSettings);

    await _notificationsPlugin.initialize(initSettings);

    tzdata.initializeTimeZones();
  }

  Future<void> showRandomRecipeNotification(String recipeName) async {
    final androidDetails = AndroidNotificationDetails(
      'daily_recipe_channel',
      'Daily Recipe',
      channelDescription: 'Notification for random recipe',
      importance: Importance.max,
      priority: Priority.high,
    );

    final notificationDetails = NotificationDetails(android: androidDetails);

    await _notificationsPlugin.show(
      0,
      'Recipe of the Minute',
      'Check out: $recipeName',
      notificationDetails,
    );
  }

  Future<void> scheduleRepeatingNotification(String recipeName) async {
    final androidDetails = AndroidNotificationDetails(
      'repeating_channel',
      'Repeating Recipe',
      channelDescription: 'Notification every minute',
      importance: Importance.max,
      priority: Priority.high,
    );

    final notificationDetails = NotificationDetails(android: androidDetails);

    await _notificationsPlugin.periodicallyShow(
      1,
      'Recipe of the Minute',
      'Check out: $recipeName',
      RepeatInterval.everyMinute,
      notificationDetails,
      androidAllowWhileIdle: true,
    );
  }
}
