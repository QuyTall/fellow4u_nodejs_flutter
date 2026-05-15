// lib/services/explore_service.dart
import '../models/guide_model.dart';
import '../models/tour_model.dart';
import '../constants/api_constants.dart';
import 'api_service.dart';

class ExploreService {
  Future<List<GuideModel>> getGuides({String? city}) async {
    String url = ApiConstants.guides;
    if (city != null && city.isNotEmpty) url += '?city=$city';
    final r = await ApiService.get(url);
    return (r['data'] as List).map((e) => GuideModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<TourModel>> getTours() async {
    final r = await ApiService.get(ApiConstants.tours);
    return (r['data'] as List).map((e) => TourModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}
