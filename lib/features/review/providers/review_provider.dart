import 'package:flutter/material.dart';
import '../../../core/services/api_service.dart';

class ReviewProvider with ChangeNotifier {
  final ApiService _apiService;

  ReviewProvider(this._apiService);

  bool _isLoading = false;
  String? _error;
  List<Map<String, dynamic>> _reviews = [];

  // Getters
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<Map<String, dynamic>> get reviews => _reviews;

  // Submit review
  Future<bool> submitReview({
    required int rating,
    required String review,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await _apiService.post(
        '/reviews',
        {
          'rating': rating,
          'review': review,
          'appVersion': '1.0.0',
          'platform': 'mobile',
        },
      );

      if (response.isSuccess) {
        await fetchReviews(); // Refresh the list
        return true;
      } else {
        _setError(response.error ?? 'Failed to submit review');
        return false;
      }
    } catch (e) {
      _setError('An unexpected error occurred');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Fetch reviews (for admin)
  Future<void> fetchReviews() async {
    _setLoading(true);
    _clearError();

    try {
      final response = await _apiService.get('/reviews');

      if (response.isSuccess) {
        _reviews = List<Map<String, dynamic>>.from(response.data);
      } else {
        _setError(response.error ?? 'Failed to fetch reviews');
      }
    } catch (e) {
      _setError('An unexpected error occurred');
    } finally {
      _setLoading(false);
    }
  }

  // Helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }
}