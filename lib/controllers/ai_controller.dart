import '../services/ai_service.dart';

class AIController {
  static Future<String> summarize(String text) async {
    return await AIService.summarize(text);
  }

  static Future<String> flashcards(String text) async {
    return await AIService.flashcards(text);
  }

  static Future<String> quiz(String text) async {
    return await AIService.quiz(text);
  }
}