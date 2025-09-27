import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'local_storage_service.dart';
import 'api_service.dart';

class OfflineService {
  static final OfflineService _instance = OfflineService._internal();
  factory OfflineService() => _instance;
  OfflineService._internal();

  final Connectivity _connectivity = Connectivity();
  bool _isOnline = true;

  bool get isOnline => _isOnline;
  bool get isOffline => !_isOnline;

  // Initialize connectivity monitoring
  Future<void> initialize() async {
    _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
      _updateConnectionStatus(result != ConnectivityResult.none);
    });

    // Check initial connectivity
    final result = await _connectivity.checkConnectivity();
    _updateConnectionStatus(result != ConnectivityResult.none);
  }

  void _updateConnectionStatus(bool isConnected) {
    _isOnline = isConnected;
    if (_isOnline) {
      _syncOfflineData();
    }
  }

  // Save data for offline use
  Future<void> saveForOffline(String key, Map<String, dynamic> data) async {
    await LocalStorageService.addToSyncQueue('save', {
      'key': key,
      'data': data,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  // Queue complaint for sync when online
  Future<void> queueComplaint(Map<String, dynamic> complaintData) async {
    await LocalStorageService.addToSyncQueue('complaint', {
      'data': complaintData,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  // Queue missed pickup for sync when online
  Future<void> queueMissedPickup(Map<String, dynamic> pickupData) async {
    await LocalStorageService.addToSyncQueue('missed_pickup', {
      'data': pickupData,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  // Sync offline data when connection is restored
  Future<void> _syncOfflineData() async {
    try {
      final syncQueue = await LocalStorageService.getSyncQueue();
      final apiService = ApiService();

      for (final item in syncQueue) {
        final type = item['type'] as String;
        final data = item['data'] as Map<String, dynamic>;

        bool success = false;

        switch (type) {
          case 'complaint':
            final response = await apiService.post('/complaints', data['data']);
            success = response.isSuccess;
            break;
          case 'missed_pickup':
            final response = await apiService.post('/missed-pickups', data['data']);
            success = response.isSuccess;
            break;
          case 'review':
            final response = await apiService.post('/reviews', data['data']);
            success = response.isSuccess;
            break;
        }

        if (success) {
          await LocalStorageService.removeSyncQueueItem(item['id']);
        }
      }
    } catch (e) {
      print('Sync failed: $e');
    }
  }

  // Get cached data for offline use
  Future<List<Map<String, dynamic>>> getCachedComplaints() async {
    return await LocalStorageService.getComplaintDrafts();
  }

  Future<List<Map<String, dynamic>>> getCachedSchedules() async {
    return await LocalStorageService.getCachedSchedules();
  }

  Future<List<Map<String, dynamic>>> getCachedNotifications() async {
    return await LocalStorageService.getCachedNotifications();
  }
}