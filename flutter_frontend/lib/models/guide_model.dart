// lib/models/guide_model.dart
import 'dart:convert';

class GuideModel {
  final String       id;
  final String       fullName;
  final String       location;
  final List<String> languages;
  final double       feePerHour;
  final double       avgRating;
  final int          reviewCount;
  final String?      avatarUrl;
  final String       bio;

  const GuideModel({
    required this.id,
    required this.fullName,
    required this.location,
    required this.languages,
    required this.feePerHour,
    required this.avgRating,
    required this.reviewCount,
    this.avatarUrl,
    required this.bio,
  });

  // ✅ MySQL trả DECIMAL dạng String "15.00" → dùng tryParse
  factory GuideModel.fromJson(Map<String, dynamic> j) => GuideModel(
    id:          j['id']?.toString()        ?? '',
    fullName:    j['full_name']?.toString() ?? '',
    location:    j['location']?.toString()  ?? '',
    feePerHour:  double.tryParse(j['fee_per_hour']?.toString() ?? '0') ?? 0,
    avgRating:   double.tryParse(j['avg_rating']?.toString()   ?? '0') ?? 0,
    reviewCount: int.tryParse(j['review_count']?.toString()    ?? '0') ?? 0,
    avatarUrl:   j['avatar_url']?.toString(),
    bio:         j['bio']?.toString() ?? '',
    languages:   _parseList(j['languages']),
  );

  // Parse list an toàn: JSON array, List, hoặc plain string
  static List<String> _parseList(dynamic val) {
    if (val == null) return [];
    if (val is List) return val.map((e) => e.toString()).toList();
    final str = val.toString().trim();
    if (str.isEmpty) return [];
    try {
      final decoded = jsonDecode(str);
      if (decoded is List) return decoded.map((e) => e.toString()).toList();
    } catch (_) {}
    return str.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
  }
}
