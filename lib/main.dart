import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Metromony Spark',
      debugShowCheckedModeBanner: false,
      theme: getDarkTheme(),
      home: const OnboardingScreen(),
    );
  }
}
