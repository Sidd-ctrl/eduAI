import 'package:usage_stats/usage_stats.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class FocusService {
  static final FlutterLocalNotificationsPlugin notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const AndroidInitializationSettings android =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings =
        InitializationSettings(android: android);

    await notifications.initialize(settings);
  }

  /// 🔹 Request permissions
  static Future<void> requestPermissions() async {
    await Permission.notification.request();
    await Permission.systemAlertWindow.request();
  }

  /// 🔹 Check app usage (detect distraction)
  static Future<bool> isUserDistracted() async {
    DateTime end = DateTime.now();
    DateTime start = end.subtract(const Duration(seconds: 10));

    List<UsageInfo> info = await UsageStats.queryUsageStats(start, end);

    if (info.isEmpty) return false;

    info.sort((a, b) =>
        (b.lastTimeUsed ?? 0).compareTo(a.lastTimeUsed ?? 0));

    String currentApp = info.first.packageName ?? "";

    // Add apps you want to block
    List<String> distractingApps = [
      "com.instagram.android",
      "com.facebook.katana",
      "com.whatsapp"
    ];

    return distractingApps.contains(currentApp);
  }

  /// 🔹 Send warning notification
  static Future<void> sendAlert() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'focus_channel',
      'Focus Alerts',
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails details =
        NotificationDetails(android: androidDetails);

    await notifications.show(
      0,
      "Stay Focused 🚀",
      "You switched apps! Get back to study.",
      details,
    );
  }
}