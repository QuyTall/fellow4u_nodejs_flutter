// lib/models/tour_model.dart
class TourModel {
  final String  id;
  final String  title;
  final double  price;
  final String  duration;
  final String  date;
  final double  avgRating;
  final int     reviewCount;
  final String? imageUrl;
  final bool    isFavorite;
  final String  providerId;
  final String  providerName;

  const TourModel({
    required this.id,
    required this.title,
    required this.price,
    required this.duration,
    required this.date,
    required this.avgRating,
    this.reviewCount = 0,
    this.imageUrl,
    required this.isFavorite,
    required this.providerId,
    this.providerName = '',
  });

  // ✅ MySQL trả DECIMAL dạng String "400.00" → dùng tryParse
  factory TourModel.fromJson(Map<String, dynamic> j) => TourModel(
    id:           j['id']?.toString()           ?? '',
    title:        j['title']?.toString()        ?? '',
    price:        double.tryParse(j['price']?.toString()       ?? '0') ?? 0,
    duration:     j['duration']?.toString()     ?? '',
    date:         j['tour_date']?.toString()    ?? '',
    avgRating:    double.tryParse(j['avg_rating']?.toString()  ?? '0') ?? 0,
    reviewCount:  int.tryParse(j['review_count']?.toString()   ?? '0') ?? 0,
    imageUrl:     j['image_url']?.toString(),
    isFavorite:   j['is_favorite'] == 1 || j['is_favorite'] == true,
    providerId:   j['provider_id']?.toString()  ?? '',
    providerName: j['provider_name']?.toString() ?? '',
  );

  String get priceDisplay => '\$${price.toStringAsFixed(0)}.00';
}
