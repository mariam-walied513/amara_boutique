import 'package:flutter/material.dart';
import '../theme.dart';
import 'sign_up_screen.dart';
import 'main_shell.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Amara Boutique')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const Text(
                'WELCOME BACK',
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.5,
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Sans-Serif',
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Sign in to Your Account',
                style: TextStyle(fontSize: 26, color: AppTheme.textDark),
              ),
              const SizedBox(height: 6),
              const Text(
                'Access your saved pieces, shades, and private orders.',
                style: TextStyle(color: AppTheme.textMuted, fontSize: 13, fontFamily: 'Sans-Serif'),
              ),
              const SizedBox(height: 28),
              const Text('Email', style: TextStyle(fontWeight: FontWeight.w500, fontFamily: 'Sans-Serif')),
              const SizedBox(height: 6),
              const TextField(
                decoration: InputDecoration(
                  hintText: 'camille@example.com',
                  prefixIcon: Icon(Icons.email_outlined, size: 20),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Password', style: TextStyle(fontWeight: FontWeight.w500, fontFamily: 'Sans-Serif')),
                  Text('Forgot Password?', style: TextStyle(color: AppTheme.textMuted, fontSize: 12, fontFamily: 'Sans-Serif')),
                ],
              ),
              const SizedBox(height: 6),
              TextField(
                obscureText: _obscure,
                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  prefixIcon: const Icon(Icons.lock_outline, size: 20),
                  suffixIcon: IconButton(
                    icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined, size: 20),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const MainShell()),
                  );
                },
                child: const Text('Sign In'),
              ),
              const SizedBox(height: 24),
              Row(
                children: const [
                  Expanded(child: Divider(color: AppTheme.border)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text('OR CONTINUE WITH', style: TextStyle(fontSize: 10, color: AppTheme.textMuted, fontFamily: 'Sans-Serif')),
                  ),
                  Expanded(child: Divider(color: AppTheme.border)),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.g_mobiledata, color: AppTheme.textDark),
                      label: const Text('Google', style: TextStyle(color: AppTheme.textDark, fontFamily: 'Sans-Serif')),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: AppTheme.border),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.apple, color: AppTheme.textDark, size: 20),
                      label: const Text('Apple', style: TextStyle(color: AppTheme.textDark, fontFamily: 'Sans-Serif')),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: AppTheme.border),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 36),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('New to Amara Boutique? ', style: TextStyle(color: AppTheme.textMuted, fontFamily: 'Sans-Serif')),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const SignUpScreen()),
                      );
                    },
                    child: const Text(
                      'Create Account',
                      style: TextStyle(color: AppTheme.textDark, fontWeight: FontWeight.w600, fontFamily: 'Sans-Serif'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
