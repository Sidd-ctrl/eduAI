import 'package:flutter/material.dart';
import '../study/study_screen.dart';
import '../ai/ai_screen.dart';
import '../news/news_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget buildCard(BuildContext context, String title, IconData icon, Widget screen) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Theme.of(context).cardColor,
        ),
        child: Column(
          children: [
            Icon(icon, size: 40),
            const SizedBox(height: 10),
            Text(title, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          children: [
            buildCard(context, "AI Assistant", Icons.smart_toy, const AIScreen()),
            buildCard(context, "Study Mode", Icons.timer, const StudyScreen()),
            buildCard(context, "Daily News", Icons.newspaper, const NewsScreen()),
            buildCard(context, "Flashcards", Icons.style, const StudyScreen()),
            buildCard(context, "Quiz Generator", Icons.quiz, const StudyScreen()),
            buildCard(context, "Analytics", Icons.bar_chart, const StudyScreen()),
          ],
        ),
      ),
    );
  }
}