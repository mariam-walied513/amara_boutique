import 'package:amara_boutique/screens/splach_screen.dart';
import 'package:flutter/material.dart';
import 'theme.dart';

void main() {
  runApp(const AmaraBoutiqueApp());
}

class AmaraBoutiqueApp extends StatelessWidget {
  const AmaraBoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Amara Boutique',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
