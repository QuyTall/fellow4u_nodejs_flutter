// lib/providers/auth_provider.dart
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/user_service.dart';

class AuthProvider extends ChangeNotifier {
  final _auth = AuthService();
  final _user = UserService();

  UserModel? _currentUser;
  bool       _isLoading = false;
  String?    _error;

  UserModel? get user      => _currentUser;
  bool       get isLoading => _isLoading;
  String?    get error     => _error;
  bool       get isLoggedIn => _currentUser != null;

  Future<void> checkLogin() async {
    _currentUser = await _auth.getCurrentUser();
    notifyListeners();
  }

  Future<bool> signUp({required String email, required String password, required String fullName, required String role}) async {
    _isLoading = true; _error = null; notifyListeners();
    try {
      _currentUser = await _auth.signUp(email: email, password: password, fullName: fullName, role: role);
      return true;
    } catch (e) {
      _error = _parse(e.toString()); return false;
    } finally {
      _isLoading = false; notifyListeners();
    }
  }

  Future<bool> signIn({required String email, required String password}) async {
    _isLoading = true; _error = null; notifyListeners();
    try {
      _currentUser = await _auth.signIn(email: email, password: password);
      return true;
    } catch (e) {
      _error = _parse(e.toString()); return false;
    } finally {
      _isLoading = false; notifyListeners();
    }
  }

  Future<bool> updateProfile({required String fullName, String? avatarUrl}) async {
    if (_currentUser == null) return false;
    _isLoading = true; _error = null; notifyListeners();
    try {
      _currentUser = await _user.updateProfile(fullName: fullName, avatarUrl: avatarUrl);
      return true;
    } catch (e) {
      _error = e.toString(); return false;
    } finally {
      _isLoading = false; notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    _currentUser = null; _error = null;
    notifyListeners();
  }

  String _parse(String e) {
    if (e.contains('Email đã được đăng ký')) return 'Email này đã được đăng ký';
    if (e.contains('Sai mật khẩu'))          return 'Sai mật khẩu';
    if (e.contains('Tài khoản không tồn tại'))return 'Tài khoản không tồn tại';
    if (e.contains('kết nối'))               return 'Không kết nối được server';
    return e.replaceAll('Exception: ', '');
  }
}
