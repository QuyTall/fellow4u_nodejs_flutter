// lib/services/auth_service.dart
import '../models/user_model.dart';
import '../constants/api_constants.dart';
import 'api_service.dart';

class AuthService {
  Future<UserModel> signUp({required String email, required String password, required String fullName, required String role}) async {
    final r    = await ApiService.post(ApiConstants.signUp, {'email':email,'password':password,'full_name':fullName,'role':role}, auth: false);
    final data = r['data'] as Map<String, dynamic>;
    await ApiService.saveToken(data['token'] as String);
    final user = UserModel.fromJson(data['user'] as Map<String, dynamic>);
    await ApiService.saveUserData(user.toJson());
    return user;
  }

  Future<UserModel> signIn({required String email, required String password}) async {
    final r    = await ApiService.post(ApiConstants.signIn, {'email':email,'password':password}, auth: false);
    final data = r['data'] as Map<String, dynamic>;
    await ApiService.saveToken(data['token'] as String);
    final user = UserModel.fromJson(data['user'] as Map<String, dynamic>);
    await ApiService.saveUserData(user.toJson());
    return user;
  }

  Future<void> signOut() async => ApiService.clearAll();

  Future<UserModel?> getCurrentUser() async {
    final token = await ApiService.getToken();
    if (token == null) return null;
    final data = await ApiService.getUserData();
    if (data == null) return null;
    return UserModel.fromJson(data);
  }
}
