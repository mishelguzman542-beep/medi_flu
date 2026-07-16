import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MediControlApp());
}

class MediControlApp extends StatelessWidget {
  const MediControlApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MediControl',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}