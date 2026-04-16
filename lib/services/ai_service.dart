import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  static const String apiKey = "YOUR_API_KEY_HERE"; // replace for now
  static const String baseUrl = "https://api.openai.com/v1/chat/completions";

  static Future<String> sendPrompt(String prompt) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $apiKey",
      },
      body: jsonEncode({
        "model": "gpt-4o-mini",
        "messages": [
          {"role": "system", "content": "You are a helpful educational AI."},
          {"role": "user", "content": prompt}
        ],
        "temperature": 0.7
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["choices"][0]["message"]["content"];
    } else {
      return "Error: ${response.body}";
    }
  }

  // 🔹 Summarization
  static Future<String> summarize(String text) async {
    return await sendPrompt(
      "Summarize this in simple terms:\n$text",
    );
  }

  // 🔹 Flashcards
  static Future<String> generateFlashcards(String text) async {
    return await sendPrompt(
      "Create flashcards (Q/A format) from:\n$text",
    );
  }

  // 🔹 Quiz
  static Future<String> generateQuiz(String text) async {
    return await sendPrompt(
      "Create 5 MCQ questions with answers from:\n$text",
    );
  }
}