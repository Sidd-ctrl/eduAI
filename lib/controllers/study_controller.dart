import '../models/study_session_model.dart';
import '../services/storage_service.dart';

class StudyController {
  static Future<void> saveSession(StudySession session) async {
    List sessions = await StorageService.getSessions();
    sessions.add(session.toJson());
    await StorageService.saveSessions(sessions);
  }

  static Future<List<StudySession>> getSessions() async {
    final data = await StorageService.getSessions();
    return data.map<StudySession>((e) => StudySession.fromJson(e)).toList();
  }
}