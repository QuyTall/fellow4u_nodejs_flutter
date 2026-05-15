// lib/providers/explore_provider.dart
import 'package:flutter/material.dart';
import '../models/guide_model.dart';
import '../models/tour_model.dart';
import '../services/explore_service.dart';

class ExploreProvider extends ChangeNotifier {
  final _service = ExploreService();

  List<GuideModel> _guides    = [];
  List<TourModel>  _tours     = [];
  bool             _isLoading = false;
  String?          _error;

  List<GuideModel> get guides    => _guides;
  List<TourModel>  get tours     => _tours;
  bool             get isLoading => _isLoading;
  String?          get error     => _error;

  Future<void> startListening() async {
    _isLoading = true; notifyListeners();
    try {
      _guides = await _service.getGuides();
      _tours  = await _service.getTours();
      _error  = null;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false; notifyListeners();
    }
  }

  void stopListening() {}
}
