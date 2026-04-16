import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'features/auth/login_screen.dart';

void main() {
  runApp(const EduAI());
}

class EduAI extends StatelessWidget {
  const EduAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduAI',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system,
      home: const LoginScreen(),
    );
  }

}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await StorageService.init(); //

  runApp(const MyApp());
}