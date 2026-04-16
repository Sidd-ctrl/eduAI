import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static late SharedPreferences _prefs;

  // Initialize storage (call once in main)
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // =========================
  // USER STORAGE
  // =========================

  static Future<void> saveUser(Map<String, dynamic> user) async {
    String json = jsonEncode(user);
    await _prefs.setString("user", json);
  }

  static Future<Map<String, dynamic>?> getUser() async {
    String? json = _prefs.getString("user");
    if (json == null) return null;
    return jsonDecode(json);
  }

  static Future<bool> isLoggedIn() async {
    return _prefs.containsKey("user");
  }

  static Future<void> logout() async {
    await _prefs.remove("user");
  }

  // =========================
  // STUDY SESSIONS
  // =========================

  static Future<void> saveSessions(List sessions) async {
    await _prefs.setString("sessions", jsonEncode(sessions));
  }

  static Future<List> getSessions() async {
    String? data = _prefs.getString("sessions");
    if (data == null) return [];
    return jsonDecode(data);
  }

  // =========================
  // FLASHCARDS
  // =========================

  static Future<void> saveFlashcards(List cards) async {
    await _prefs.setString("flashcards", jsonEncode(cards));
  }

  static Future<List> getFlashcards() async {
    String? data = _prefs.getString("flashcards");
    if (data == null) return [];
    return jsonDecode(data);
  }

  // =========================
  // QUIZ
  // =========================

  static Future<void> saveQuiz(List quiz) async {
    await _prefs.setString("quiz", jsonEncode(quiz));
  }

  static Future<List> getQuiz() async {
    String? data = _prefs.getString("quiz");
    if (data == null) return [];
    return jsonDecode(data);
  }

  // =========================
  // ANALYTICS
  // =========================

  static Future<void> saveTotalTime(int time) async {
    int current = _prefs.getInt("total_time") ?? 0;
    await _prefs.setInt("total_time", current + time);
  }

  static Future<int> getTotalTime() async {
    return _prefs.getInt("total_time") ?? 0;
  }
}