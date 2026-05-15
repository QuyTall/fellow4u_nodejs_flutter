// lib/screens/auth/splash_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../theme/app_theme.dart';
import 'onboarding_screen.dart';
import '../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    final auth = context.read<AuthProvider>();
    await auth.checkLogin();
    if (!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(
      builder: (_) => auth.isLoggedIn ? const HomeScreen() : const OnboardingScreen()));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.primary,
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Text('Fellow', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
        Container(width: 42, height: 42,
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(10)),
          child: const Center(child: Text('4U', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)))),
      ]),
      const SizedBox(height: 16),
      const SizedBox(width: 24, height: 24,
        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)),
    ])),
  );
}
