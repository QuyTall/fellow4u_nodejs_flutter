// lib/screens/auth/sign_in_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../home/home_screen.dart';
import 'sign_up_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl  = TextEditingController();
  bool _obs = true;

  @override
  void dispose() { _emailCtrl.dispose(); _passCtrl.dispose(); super.dispose(); }

  Future<void> _handleSignIn() async {
    if (_emailCtrl.text.trim().isEmpty || _passCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Nhập email và mật khẩu!'), backgroundColor: Colors.red));
      return;
    }
    final auth    = context.read<AuthProvider>();
    final success = await auth.signIn(email: _emailCtrl.text.trim(), password: _passCtrl.text.trim());
    if (!mounted) return;
    if (success) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(height: 16),
      Container(width: 38, height: 38, decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
        child: const Center(child: Text('b', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)))),
      const SizedBox(height: 24),
      const Text('Sign In', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
      const SizedBox(height: 24),
      const Text('Email', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      TextField(controller: _emailCtrl, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(hintText: 'email@gmail.com')),
      const SizedBox(height: 16),
      const Text('Password', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      TextField(controller: _passCtrl, obscureText: _obs, decoration: InputDecoration(hintText: '••••••',
        suffixIcon: IconButton(icon: Icon(_obs ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 18, color: AppColors.textGrey),
          onPressed: () => setState(() => _obs = !_obs)))),
      const SizedBox(height: 24),
      Consumer<AuthProvider>(builder: (_, auth, __) => Column(children: [
        if (auth.error != null) Container(
          width: double.infinity, padding: const EdgeInsets.all(12), margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.red.shade300)),
          child: Text(auth.error!, style: TextStyle(color: Colors.red.shade700, fontSize: 13))),
        auth.isLoading
          ? const CircularProgressIndicator(color: AppColors.primary)
          : PrimaryButton(text: 'SIGN IN', onTap: _handleSignIn),
      ])),
      const SizedBox(height: 16),
      Center(child: GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpScreen())),
        child: RichText(text: const TextSpan(children: [
          TextSpan(text: "Don't have an account? ", style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
          TextSpan(text: 'Sign Up', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 13)),
        ])),
      )),
    ]))),
  );
}
