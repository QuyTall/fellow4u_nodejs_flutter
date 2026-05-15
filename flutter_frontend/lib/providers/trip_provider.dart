// lib/providers/trip_provider.dart
import 'package:flutter/material.dart';
import '../models/trip_model.dart';
import '../services/trip_service.dart';

class TripProvider extends ChangeNotifier {
  final _service = TripService();

  List<TripModel> _trips     = [];
  bool            _isLoading = false;
  String?         _error;

  List<TripModel> get trips     => _trips;
  bool            get isLoading => _isLoading;
  String?         get error     => _error;

  List<TripModel> get nextTrips    => _trips.where((t) => t.status == TripModel.statusPending    || t.status == TripModel.statusConfirmed).toList();
  List<TripModel> get currentTrips => _trips.where((t) => t.status == TripModel.statusInProgress).toList();
  List<TripModel> get pastTrips    => _trips.where((t) => t.status == TripModel.statusCompleted).toList();

  void listenMyTrips(String userId) => fetchMyTrips();

  Future<void> fetchMyTrips() async {
    _isLoading = true; _error = null; notifyListeners();
    try {
      _trips = await _service.getMyTrips();
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false; notifyListeners();
    }
  }

  Future<bool> createTrip(TripModel trip) async {
    _isLoading = true; _error = null; notifyListeners();
    try {
      await _service.createTrip(trip);
      await fetchMyTrips();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      return false;
    } finally {
      _isLoading = false; notifyListeners();
    }
  }

  Future<bool> updateTrip(String tripId, Map<String, dynamic> data) async {
    try {
      await _service.updateTrip(tripId, data);
      await fetchMyTrips();
      return true;
    } catch (e) {
      _error = e.toString(); notifyListeners(); return false;
    }
  }

  Future<bool> deleteTrip(String tripId) async {
    try {
      await _service.deleteTrip(tripId);
      _trips.removeWhere((t) => t.id == tripId);
      notifyListeners(); return true;
    } catch (e) {
      _error = e.toString(); notifyListeners(); return false;
    }
  }
}
