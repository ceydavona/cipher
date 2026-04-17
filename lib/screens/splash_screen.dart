import 'package:flutter/material.dart';
import 'dart:async';
import '../theme/colors.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final matrixText = List.generate(
      35,
      (_) => List.generate(12, (_) => '1 0 1').join('   '),
    ).join('\n');

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            colors: [Color(0xFF1A2A20), Color(0xFF050505)],
            radius: 1.2,
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Opacity(
                opacity: 0.15,
                child: Text(
                  matrixText,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.clip,
                  style: const TextStyle(
                    color: CipherColors.accent,
                    fontSize: 15,
                    height: 1.8,
                    fontFamily: 'Courier New',
                  ),
                ),
              ),
            ),

            const Center(
              child: Text(
                'CIPHER',
                style: TextStyle(
                  color: CipherColors.accent,
                  fontSize: 52,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 14,
                  fontFamily: 'Courier New',
                  shadows: [Shadow(color: CipherColors.accent, blurRadius: 20)],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
