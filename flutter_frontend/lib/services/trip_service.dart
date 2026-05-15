// lib/services/trip_service.dart
import '../models/trip_model.dart';
import '../constants/api_constants.dart';
import 'api_service.dart';

class TripService {
  Future<String> createTrip(TripModel trip) async {
    final r = await ApiService.post(ApiConstants.trips, trip.toMap());
    return r['data']['id'].toString();
  }

  Future<List<TripModel>> getMyTrips() async {
    final r    = await ApiService.get(ApiConstants.myTrips);
    final list = r['data'] as List<dynamic>;
    return list.map((e) => TripModel.fromMap(e as Map<String, dynamic>, e['id'].toString())).toList();
  }

  Future<void> updateTrip(String tripId, Map<String, dynamic> data) async {
    await ApiService.put('${ApiConstants.trips}/$tripId', data);
  }

  Future<void> deleteTrip(String tripId) async {
    await ApiService.delete('${ApiConstants.trips}/$tripId');
  }
}
