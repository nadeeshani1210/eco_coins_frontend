// main.dart
import 'package:flutter/material.dart';
import 'pages/splash_page.dart';
import 'pages/login.dart';
import 'pages/signup.dart';
import 'pages/dashboard.dart';
import 'pages/plant_tree.dart';
import 'pages/terms_page.dart'; // Added import for TermsPage

void main() {
  runApp(const EcoCoinApp());
}

class EcoCoinApp extends StatelessWidget {
  const EcoCoinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Eco Coins",
      theme: ThemeData(
        primarySwatch: Colors.green,
        fontFamily: 'Arial',
      ),
      // First page
      home: const SplashPage(),
      
      // Named routes for navigation
      routes: {
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/dashboard': (context) => const DashboardPage(),
        '/plant-tree': (context) => const PlantTreePage(),
        '/terms': (context) => const TermsPage(), // Added terms route
      },
    );
  }
}