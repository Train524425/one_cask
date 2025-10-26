import 'dart:convert';
import 'dart:async';
import 'package:flutter/services.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/collection_item.dart';

class CollectionRepository {
  static const String _storageKey = 'collection_items';
  final Connectivity _connectivity = Connectivity();
  final StreamController<bool> _connectivityController =
      StreamController<bool>.broadcast();

  Stream<bool> get connectivityStream => _connectivityController.stream;

  CollectionRepository() {
    _initConnectivityListener();
  }

  void _initConnectivityListener() {
    _connectivity.onConnectivityChanged.listen((
      List<ConnectivityResult> results,
    ) {
      final isConnected = !results.contains(ConnectivityResult.none);
      _connectivityController.add(isConnected);
    });
  }

  Future<bool> checkConnectivity() async {
    final results = await _connectivity.checkConnectivity();
    return !results.contains(ConnectivityResult.none);
  }

  Future<List<CollectionItem>> getCollectionItems() async {
    try {
      // Try to fetch from mock data first
      final isConnected = await checkConnectivity();

      // Load from local storage
      final prefs = await SharedPreferences.getInstance();
      final storedData = prefs.getString(_storageKey);

      if (storedData != null) {
        final List<dynamic> jsonList = jsonDecode(storedData);
        final items = jsonList
            .map(
              (json) => CollectionItem.fromJson(json as Map<String, dynamic>),
            )
            .toList();

        // If online, refresh in background
        if (isConnected) {
          _refreshInBackground();
        }

        return items;
      }

      // If no local data, load from mock
      return await _loadFromMockData();
    } catch (e) {
      // Fallback to mock data
      return await _loadFromMockData();
    }
  }

  Future<List<CollectionItem>> refreshCollectionItems() async {
    try {
      final items = await _loadFromMockData();
      await _saveToLocalStorage(items);
      return items;
    } catch (e) {
      // If refresh fails, return cached data
      return await getCollectionItems();
    }
  }

  Future<void> _refreshInBackground() async {
    try {
      final items = await _loadFromMockData();
      await _saveToLocalStorage(items);
    } catch (e) {
      // Silently fail background refresh
    }
  }

  Future<List<CollectionItem>> _loadFromMockData() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/collection.json',
      );
      final List<dynamic> jsonList = jsonDecode(jsonString);

      final items = jsonList
          .map((json) => CollectionItem.fromJson(json as Map<String, dynamic>))
          .toList();

      // Save to local storage
      await _saveToLocalStorage(items);

      return items;
    } catch (e) {
      throw Exception('Failed to load collection data: $e');
    }
  }

  Future<void> _saveToLocalStorage(List<CollectionItem> items) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = items.map((item) => item.toJson()).toList();
      await prefs.setString(_storageKey, jsonEncode(jsonList));
    } catch (e) {
      // Silently fail save
    }
  }

  void dispose() {
    _connectivityController.close();
  }
}
