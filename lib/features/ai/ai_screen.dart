import 'package:flutter/material.dart';
import '../../services/ai_service.dart';

class AIScreen extends StatefulWidget {
  const AIScreen({super.key});

  @override
  State<AIScreen> createState() => _AIScreenState();
}

class _AIScreenState extends State<AIScreen> {
  final TextEditingController inputController = TextEditingController();

  String output = "";
  bool loading = false;

  String selectedMode = "Summarize";

  void runAI() async {
    if (inputController.text.isEmpty) return;

    setState(() {
      loading = true;
      output = "";
    });

    String result = "";

    if (selectedMode == "Summarize") {
      result = await AIService.summarize(inputController.text);
    } else if (selectedMode == "Flashcards") {
      result = await AIService.generateFlashcards(inputController.text);
    } else if (selectedMode == "Quiz") {
      result = await AIService.generateQuiz(inputController.text);
    }

    setState(() {
      loading = false;
      output = result;
    });
  }

  Widget modeButton(String mode) {
    final isSelected = selectedMode == mode;

    return GestureDetector(
      onTap: () {
        setState(() => selectedMode = mode);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: isSelected ? Colors.deepPurple : Colors.grey.shade300,
        ),
        child: Text(
          mode,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AI Assistant")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            /// Mode Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                modeButton("Summarize"),
                modeButton("Flashcards"),
                modeButton("Quiz"),
              ],
            ),

            const SizedBox(height: 15),

            /// Input
            TextField(
              controller: inputController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: "Paste notes or topic here...",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            /// Run Button
            ElevatedButton(
              onPressed: loading ? null : runAI,
              child: loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Generate"),
            ),

            const SizedBox(height: 15),

            /// Output
            Expanded(
              child: SingleChildScrollView(
                child: Text(output),
              ),
            )
          ],
        ),
      ),
    );
  }
}