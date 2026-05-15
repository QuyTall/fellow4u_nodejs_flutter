// lib/screens/profile/profile_settings_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../auth/sign_in_screen.dart';

class ProfileSettingsScreen extends StatefulWidget {
  const ProfileSettingsScreen({super.key});
  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  bool _notif = true;

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0.5,
        leading: IconButton(icon: const Icon(Icons.close, size: 22), onPressed: () => Navigator.pop(context)),
        title: const Text('Settings')),
      body: Column(children: [
        Container(color: Colors.white, padding: const EdgeInsets.all(16),
          child: Row(children: [
            user?.avatarUrl != null
              ? ClipRRect(borderRadius: BorderRadius.circular(28), child: SafeImage(user!.avatarUrl!, width: 56, height: 56))
              : Container(width: 56, height: 56, decoration: BoxDecoration(color: AppColors.tealLight, shape: BoxShape.circle),
                  child: Center(child: Text(user?.fullName.isNotEmpty == true ? user!.fullName[0].toUpperCase() : 'U',
                    style: const TextStyle(fontSize: 22, color: AppColors.primary, fontWeight: FontWeight.bold)))),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(user?.fullName ?? '', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text(user?.role ?? '', style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
            ])),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EditProfileScreen())),
              style: ElevatedButton.styleFrom(minimumSize: const Size(110, 34), padding: const EdgeInsets.symmetric(horizontal: 10)),
              child: const Text('EDIT PROFILE', style: TextStyle(fontSize: 11))),
          ])),
        const SizedBox(height: 8),
        Container(color: Colors.white, child: Column(children: [
          _MenuItem(icon: Icons.notifications_outlined, label: 'Notifications',
            trailing: Switch(value: _notif, onChanged: (v) => setState(() => _notif = v), activeColor: AppColors.primary)),
          _MenuItem(icon: Icons.language, label: 'Languages'),
          _MenuItem(icon: Icons.payment, label: 'Payment'),
          _MenuItem(icon: Icons.privacy_tip_outlined, label: 'Privacy & Policies'),
          _MenuItem(icon: Icons.feedback_outlined, label: 'Feedback'),
        ])),
        const SizedBox(height: 8),
        Container(color: Colors.white, child: ListTile(
          title: const Text('Sign out', style: TextStyle(color: Colors.red, fontSize: 14)),
          onTap: () async {
            await context.read<AuthProvider>().signOut();
            if (!mounted) return;
            Navigator.pushAndRemoveUntil(context,
              MaterialPageRoute(builder: (_) => const SignInScreen()), (r) => false);
          },
        )),
      ]),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon; final String label; final Widget? trailing;
  const _MenuItem({required this.icon, required this.label, this.trailing});
  @override
  Widget build(BuildContext context) => Column(children: [
    ListTile(leading: Icon(icon, color: AppColors.textGrey, size: 20), title: Text(label, style: const TextStyle(fontSize: 14)),
      trailing: trailing ?? const Icon(Icons.chevron_right, color: AppColors.textGrey, size: 20), onTap: () {}),
    const Divider(height: 0, indent: 56),
  ]);
}

// ── Edit Profile Screen ───────────────────────────────────────────────
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameCtrl = TextEditingController();
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthProvider>().user;
    if (user != null) _nameCtrl.text = user.fullName;
  }

  @override
  void dispose() { _nameCtrl.dispose(); super.dispose(); }

  Future<void> _handleSave() async {
    if (_nameCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập tên!'), backgroundColor: Colors.red));
      return;
    }
    setState(() => _isProcessing = true);
    final success = await context.read<AuthProvider>().updateProfile(fullName: _nameCtrl.text.trim());
    if (!mounted) return;
    setState(() => _isProcessing = false);
    if (success) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cập nhật thành công! ✅'), backgroundColor: AppColors.primary));
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0.5,
        leading: IconButton(icon: const Icon(Icons.close, size: 22), onPressed: () => Navigator.pop(context)),
        title: const Text('Edit Profile'),
        actions: [TextButton(onPressed: _isProcessing ? null : _handleSave,
          child: Text(_isProcessing ? 'Saving...' : 'SAVE',
            style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)))]),
      body: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(children: [
        Stack(children: [
          user?.avatarUrl != null
            ? ClipRRect(borderRadius: BorderRadius.circular(44), child: SafeImage(user!.avatarUrl!, width: 88, height: 88))
            : Container(width: 88, height: 88, decoration: BoxDecoration(color: AppColors.tealLight, shape: BoxShape.circle),
                child: Center(child: Text(user?.fullName.isNotEmpty == true ? user!.fullName[0].toUpperCase() : 'U',
                  style: const TextStyle(fontSize: 32, color: AppColors.primary, fontWeight: FontWeight.bold)))),
          Positioned(bottom: 0, right: 0, child: Container(width: 28, height: 28,
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            child: const Icon(Icons.camera_alt, color: Colors.white, size: 14))),
        ]),
        const SizedBox(height: 24),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Full Name', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textGrey)),
          TextField(controller: _nameCtrl),
        ]),
        const SizedBox(height: 16),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Email', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textGrey)),
          TextField(enabled: false, controller: TextEditingController(text: user?.email ?? ''),
            style: const TextStyle(color: AppColors.textGrey)),
        ]),
        const SizedBox(height: 16),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Role', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textGrey)),
          TextField(enabled: false, controller: TextEditingController(text: user?.role ?? ''),
            style: const TextStyle(color: AppColors.textGrey)),
        ]),
        Consumer<AuthProvider>(builder: (_, auth, __) {
          if (auth.error == null) return const SizedBox();
          return Container(margin: const EdgeInsets.only(top: 16), padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.red.shade300)),
            child: Text(auth.error!, style: TextStyle(color: Colors.red.shade700)));
        }),
      ])),
    );
  }
}
