// lib/screens/auth/sign_up_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../home/home_screen.dart';
import 'sign_in_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _firstCtrl = TextEditingController();
  final _lastCtrl  = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl  = TextEditingController();
  final _confCtrl  = TextEditingController();
  String _role     = 'Traveler';
  bool _obs1 = true, _obs2 = true;

  @override
  void dispose() {
    _firstCtrl.dispose(); _lastCtrl.dispose(); _emailCtrl.dispose();
    _passCtrl.dispose();  _confCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleSignUp() async {
    if (_emailCtrl.text.trim().isEmpty || _passCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Điền đủ thông tin!'), backgroundColor: Colors.red));
      return;
    }
    if (_passCtrl.text != _confCtrl.text) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mật khẩu không khớp!'), backgroundColor: Colors.red));
      return;
    }
    final auth    = context.read<AuthProvider>();
    final success = await auth.signUp(
      email: _emailCtrl.text.trim(), password: _passCtrl.text.trim(),
      fullName: '${_firstCtrl.text.trim()} ${_lastCtrl.text.trim()}'.trim(),
      role: _role.toLowerCase(),
    );
    if (!mounted) return;
    if (success) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const SizedBox(height: 16),
      _Logo(),
      const SizedBox(height: 24),
      const Text('Sign Up', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
      const SizedBox(height: 20),
      Row(children: [
        _RoleChip('Traveler', _role == 'Traveler', () => setState(() => _role = 'Traveler')),
        const SizedBox(width: 24),
        _RoleChip('Guide', _role == 'Guide', () => setState(() => _role = 'Guide')),
      ]),
      const SizedBox(height: 16),
      Row(children: [
        Expanded(child: _Field('First Name', _firstCtrl)),
        const SizedBox(width: 16),
        Expanded(child: _Field('Last Name', _lastCtrl)),
      ]),
      const SizedBox(height: 12),
      _Field('Email', _emailCtrl),
      const SizedBox(height: 12),
      _Field('Password', _passCtrl, obscure: _obs1, onToggle: () => setState(() => _obs1 = !_obs1)),
      const SizedBox(height: 12),
      _Field('Confirm Password', _confCtrl, obscure: _obs2, onToggle: () => setState(() => _obs2 = !_obs2)),
      const SizedBox(height: 24),
      Consumer<AuthProvider>(builder: (_, auth, __) => Column(children: [
        if (auth.error != null) Container(
          width: double.infinity, padding: const EdgeInsets.all(12), margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.red.shade300)),
          child: Text(auth.error!, style: TextStyle(color: Colors.red.shade700, fontSize: 13)),
        ),
        auth.isLoading
          ? const CircularProgressIndicator(color: AppColors.primary)
          : PrimaryButton(text: 'SIGN UP', onTap: _handleSignUp),
      ])),
      const SizedBox(height: 16),
      Center(child: GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignInScreen())),
        child: RichText(text: const TextSpan(children: [
          TextSpan(text: 'Already have an account? ', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
          TextSpan(text: 'Sign In', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 13)),
        ])),
      )),
    ]))),
  );

  Widget _Field(String label, TextEditingController ctrl, {bool obscure = false, VoidCallback? onToggle}) =>
    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      TextField(controller: ctrl, obscureText: obscure,
        decoration: InputDecoration(suffixIcon: onToggle != null ? IconButton(
          icon: Icon(obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 18, color: AppColors.textGrey),
          onPressed: onToggle) : null)),
    ]);
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(width: 38, height: 38,
    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
    child: const Center(child: Text('b', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic))));
}

class _RoleChip extends StatelessWidget {
  final String label; final bool selected; final VoidCallback onTap;
  const _RoleChip(this.label, this.selected, this.onTap);
  @override
  Widget build(BuildContext context) => GestureDetector(onTap: onTap,
    child: Row(children: [
      Container(width: 18, height: 18, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: selected ? AppColors.primary : Colors.grey, width: 2)),
        child: selected ? Center(child: Container(width: 9, height: 9, decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle))) : null),
      const SizedBox(width: 6),
      Text(label, style: TextStyle(color: selected ? AppColors.primary : AppColors.textGrey, fontWeight: FontWeight.w500)),
    ]));
}
