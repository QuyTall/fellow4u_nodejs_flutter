// lib/models/user_model.dart
class UserModel {
  final String  id;
  final String  email;
  final String  fullName;
  final String  role;
  final String? avatarUrl;

  const UserModel({
    required this.id,
    required this.email,
    required this.fullName,
    required this.role,
    this.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> j) => UserModel(
    id:        j['id']?.toString()        ?? '',
    email:     j['email']                 ?? '',
    fullName:  j['full_name']             ?? '',
    role:      j['role']                  ?? 'traveler',
    avatarUrl: j['avatar_url'],
  );

  Map<String, dynamic> toJson() => {
    'id':         id,
    'email':      email,
    'full_name':  fullName,
    'role':       role,
    'avatar_url': avatarUrl,
  };

  bool get isGuide    => role == 'guide';
  bool get isTraveler => role == 'traveler';
}
