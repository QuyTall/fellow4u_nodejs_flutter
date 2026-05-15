// lib/screens/auth/onboarding_screen.dart
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import 'sign_in_screen.dart';
import 'sign_up_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(fit: StackFit.expand, children: [
      SafeImage('https://picsum.photos/600/900?random=1', fit: BoxFit.cover),
      Container(color: Colors.black.withOpacity(0.5)),
      SafeArea(child: Padding(padding: const EdgeInsets.all(24), child: Column(children: [
        const Spacer(),
        const Text('Fellow4U', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Your travel guide companion', style: TextStyle(color: Colors.white70, fontSize: 16)),
        const SizedBox(height: 40),
        PrimaryButton(text: 'GET STARTED', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpScreen()))),
        const SizedBox(height: 12),
        GestureDetector(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignInScreen())),
          child: const Text('Already have an account? Sign In', style: TextStyle(color: Colors.white70, fontSize: 14))),
        const SizedBox(height: 24),
      ]))),
    ]),
  );
}
