import 'package:flutter/material.dart';
import '../theme.dart';
import 'sign_up_screen.dart';
import 'main_shell.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          child: Column(
            children: [
              const Text(
                'FASHION . BEAUTY',
                style: TextStyle(
                  letterSpacing: 3,
                  fontSize: 11,
                  color: AppTheme.textMuted,
                  fontFamily: 'Sans-Serif',
                ),
              ),
              const Spacer(),
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppTheme.border, width: 1.5),
                ),
                child: const Center(
                  child: Text(
                    'A',
                    style: TextStyle(
                      fontSize: 28,
                      color: AppTheme.textDark,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Amara Boutique',
                style: TextStyle(
                  fontSize: 32,
                  color: AppTheme.textDark,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'where effortless style meet\neveryday beauty',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textMuted,
                  height: 1.4,
                  fontFamily: 'Sans-Serif',
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SignUpScreen()),
                  );
                },
                child: const Text('Get Started'),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const MainShell()),
                  );
                },
                child: const Text(
                  'Browse as Guest',
                  style: TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 14,
                    fontFamily: 'Sans-Serif',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
