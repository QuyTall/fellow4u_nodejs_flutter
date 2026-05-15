// lib/services/user_service.dart
import '../models/user_model.dart';
import '../constants/api_constants.dart';
import 'api_service.dart';

class UserService {
  Future<UserModel> updateProfile({required String fullName, String? avatarUrl}) async {
    final body = <String, dynamic>{'full_name': fullName};
    if (avatarUrl != null) body['avatar_url'] = avatarUrl;
    final r    = await ApiService.put(ApiConstants.updateUser, body);
    final user = UserModel.fromJson(r['data'] as Map<String, dynamic>);
    await ApiService.saveUserData(user.toJson());
    return user;
  }
}
