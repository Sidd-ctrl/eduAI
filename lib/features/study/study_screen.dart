import 'dart:async';
import 'package:flutter/material.dart';
import '../../services/focus_service.dart';

class StudyScreen extends StatefulWidget {
  const StudyScreen({super.key});

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  bool studying = false;
  int seconds = 0;
  Timer? timer;

  void startStudy() async {
    await FocusService.requestPermissions();
    await FocusService.init();

    setState(() => studying = true);

    timer = Timer.periodic(const Duration(seconds: 5), (t) async {
      seconds += 5;

      bool distracted = await FocusService.isUserDistracted();

      if (distracted) {
        await FocusService.sendAlert();
      }

      setState(() {});
    });
  }

  void stopStudy() {
    timer?.cancel();
    setState(() => studying = false);
  }

  String formatTime(int sec) {
    int min = sec ~/ 60;
    int s = sec % 60;
    return "$min:${s.toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Focus Mode')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),

            /// Timer Display
            Text(
              formatTime(seconds),
              style: const TextStyle(fontSize: 40),
            ),

            const SizedBox(height: 30),

            /// Button
            ElevatedButton(
              onPressed: studying ? stopStudy : startStudy,
              child: Text(studying ? "Stop Session" : "Start Focus"),
            ),

            const SizedBox(height: 30),

            /// Info
            const Text(
              "⚡ Focus Mode Active:\n"
              "- Tracks app usage\n"
              "- Alerts if distracted\n"
              "- Monitors study time",
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}