import 'storage_service.dart';

class AnalyticsService {
  // Total study time
  static Future<int> totalTime() async {
    return await StorageService.getTotalTime();
  }

  // Save study time
  static Future<void> addTime(int seconds) async {
    await StorageService.saveTotalTime(seconds);
  }
}