import '../controllers/study_controller.dart';

class AnalyticsController {
  static Future<int> totalStudyTime() async {
    final sessions = await StudyController.getSessions();
    int total = 0;

    for (var s in sessions) {
      total += s.duration;
    }

    return total;
  }
}