import 'package:flutter/material.dart';
import 'utils/app_theme.dart';
import 'screens/auth/splash_screen.dart';

void main() {
  runApp(const DormifyApp());
}

class DormifyApp extends StatelessWidget {
  const DormifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dormify',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}