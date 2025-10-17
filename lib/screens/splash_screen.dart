import 'package:flutter/material.dart';
import '../widgets/ui.dart';
import 'login_screen.dart';

class SplashScreen extends StatelessWidget {
  static const route = '/';
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF1EAFE), Color(0xFF8E77D9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            const Text(
              'NS',
              style: TextStyle(
                fontSize: 96,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            const Text('NotStress', style: TextStyle(fontSize: 20, color: Colors.white70)),
            const Spacer(),
            PrimaryButton(
              text: 'Comenzar',
              onPressed: () => Navigator.pushReplacementNamed(context, LoginScreen.route),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
