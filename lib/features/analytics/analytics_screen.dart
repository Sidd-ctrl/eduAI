import 'package:flutter/material.dart';
import '../../controllers/analytics_controller.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  int total = 0;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    final t = await AnalyticsController.totalStudyTime();
    setState(() => total = t);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Analytics")),
      body: Center(child: Text("Total Study Time: $total sec")),
    );
  }
}