// lib/constants/api_constants.dart
class ApiConstants {
  static const String baseUrl       = 'http://localhost:3000/api';
  static const String signUp        = '$baseUrl/auth/signup';
  static const String signIn        = '$baseUrl/auth/signin';
  static const String profile       = '$baseUrl/users/profile';
  static const String updateUser    = '$baseUrl/users/update';
  static const String trips         = '$baseUrl/trips';
  static const String myTrips       = '$baseUrl/trips/my';
  static const String guides        = '$baseUrl/guides';
  static const String tours         = '$baseUrl/tours';
  static const String messages      = '$baseUrl/messages';
  static const String notifications = '$baseUrl/notifications';
}
