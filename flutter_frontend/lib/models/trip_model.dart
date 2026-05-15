// lib/models/trip_model.dart
import 'dart:convert';

class TripModel {
  final String        id;
  final String        travelerId;
  final String?       guideId;
  final String        city;
  final DateTime      date;
  final String        timeFrom;
  final String        timeTo;
  final int           numTravelers;
  final double        fee;
  final List<String>  languages;
  final List<String>  attractions;
  final String        status;
  final DateTime      createdAt;

  static const String statusPending    = 'pending';
  static const String statusConfirmed  = 'confirmed';
  static const String statusInProgress = 'in_progress';
  static const String statusCompleted  = 'completed';
  static const String statusCancelled  = 'cancelled';

  const TripModel({
    required this.id,
    required this.travelerId,
    this.guideId,
    required this.city,
    required this.date,
    required this.timeFrom,
    required this.timeTo,
    required this.numTravelers,
    required this.fee,
    required this.languages,
    required this.attractions,
    required this.status,
    required this.createdAt,
  });

  // Parse list an toàn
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

  // ✅ Fix: dùng tryParse cho tất cả số từ MySQL
  factory TripModel.fromMap(Map<String, dynamic> m, String docId) {
    DateTime parseDate(dynamic v) {
      if (v == null) return DateTime.now();
      return DateTime.tryParse(v.toString()) ?? DateTime.now();
    }
    return TripModel(
      id:           m['id']?.toString()           ?? docId,
      travelerId:   m['traveler_id']?.toString()  ?? '',
      guideId:      m['guide_id']?.toString(),
      city:         m['city']?.toString()         ?? '',
      date:         parseDate(m['trip_date']),
      timeFrom:     m['time_from']?.toString()    ?? '',
      timeTo:       m['time_to']?.toString()      ?? '',
      numTravelers: int.tryParse(m['num_travelers']?.toString() ?? '1') ?? 1,
      fee:          double.tryParse(m['fee']?.toString() ?? '0')        ?? 0,
      languages:    _parseList(m['languages']),
      attractions:  _parseList(m['attractions']),
      status:       m['status']?.toString()       ?? statusPending,
      createdAt:    parseDate(m['created_at']),
    );
  }

  Map<String, dynamic> toMap() => {
    'city':          city,
    'trip_date':     '${date.year}-${date.month.toString().padLeft(2,'0')}-${date.day.toString().padLeft(2,'0')}',
    'time_from':     timeFrom,
    'time_to':       timeTo,
    'num_travelers': numTravelers,
    'fee':           fee,
    'languages':     languages,
    'attractions':   attractions,
  };
}
