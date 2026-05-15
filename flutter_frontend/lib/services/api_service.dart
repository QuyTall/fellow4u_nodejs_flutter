// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static Future<String?> getToken() async {
    final p = await SharedPreferences.getInstance();
    return p.getString('jwt_token');
  }
  static Future<void> saveToken(String t) async {
    final p = await SharedPreferences.getInstance();
    await p.setString('jwt_token', t);
  }
  static Future<void> clearAll() async {
    final p = await SharedPreferences.getInstance();
    await p.clear();
  }
  static Future<void> saveUserData(Map<String, dynamic> d) async {
    final p = await SharedPreferences.getInstance();
    await p.setString('user_data', jsonEncode(d));
  }
  static Future<Map<String, dynamic>?> getUserData() async {
    final p = await SharedPreferences.getInstance();
    final s = p.getString('user_data');
    if (s == null) return null;
    return jsonDecode(s) as Map<String, dynamic>;
  }
  static Future<Map<String, String>> _authH() async {
    final t = await getToken();
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $t',
    };
  }
  static const Map<String, String> _h = {
    'Content-Type': 'application/json',
  };
  static Map<String, dynamic> _parse(http.Response r) {
    final b = jsonDecode(r.body) as Map<String, dynamic>;
    if (r.statusCode >= 200 && r.statusCode < 300) return b;
    throw Exception(b['message'] ?? 'Lỗi server');
  }
  static Future<Map<String, dynamic>> get(String url) async {
    return _parse(await http.get(Uri.parse(url), headers: await _authH()));
  }
  static Future<Map<String, dynamic>> post(
    String url,
    Map<String, dynamic> body, {
    bool auth = true,
  }) async {
    final h = auth ? await _authH() : _h;
    return _parse(
      await http.post(Uri.parse(url), headers: h, body: jsonEncode(body)),
    );
  }
  static Future<Map<String, dynamic>> put(
    String url,
    Map<String, dynamic> body,
  ) async {
    return _parse(
      await http.put(
        Uri.parse(url),
        headers: await _authH(),
        body: jsonEncode(body),
      ),
    );
  }
  static Future<Map<String, dynamic>> delete(String url) async {
    return _parse(
      await http.delete(Uri.parse(url), headers: await _authH()),
    );
  }
}
