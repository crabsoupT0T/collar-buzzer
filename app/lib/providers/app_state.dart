import 'package:flutter/material.dart';
import '../models/cattle.dart';
import '../models/alert.dart';

class AppState extends ChangeNotifier {
  bool isLoggedIn = false;
  List<Cattle> cattleList = [];
  List<AlertItem> alerts = [];
  String selectedCattleId = '';
  String searchQuery = '';
  String statusFilter = 'All'; // All, Safe, Alert

  AppState() {
    _loadMockData();
  }

  void _loadMockData() {
    cattleList = [
      Cattle(
        id: 'c1',
        name: 'Lakshmi',
        tag: 'GOP-001',
        latitude: 12.9716,
        longitude: 77.5946,
        battery: 85,
        temperature: 38.5,
        activity: 'Grazing',
        status: 'Safe',
        lastSeen: DateTime.now().subtract(const Duration(minutes: 3)),
      ),
      Cattle(
        id: 'c2',
        name: 'Nandi',
        tag: 'GOP-002',
        latitude: 12.9750,
        longitude: 77.6000,
        battery: 62,
        temperature: 39.1,
        activity: 'Resting',
        status: 'Alert',
        lastSeen: DateTime.now().subtract(const Duration(minutes: 1)),
      ),
      Cattle(
        id: 'c3',
        name: 'Kamadhenu',
        tag: 'GOP-003',
        latitude: 12.9680,
        longitude: 77.5900,
        battery: 91,
        temperature: 38.2,
        activity: 'Walking',
        status: 'Safe',
        lastSeen: DateTime.now().subtract(const Duration(minutes: 8)),
      ),
      Cattle(
        id: 'c4',
        name: 'Ganga',
        tag: 'GOP-004',
        latitude: 12.9800,
        longitude: 77.5850,
        battery: 44,
        temperature: 38.8,
        activity: 'Grazing',
        status: 'Safe',
        lastSeen: DateTime.now().subtract(const Duration(minutes: 15)),
      ),
    ];

    alerts = [
      AlertItem(
        id: 'a1',
        cattleName: 'Nandi',
        type: 'Boundary Breach',
        message: 'Nandi crossed the eastern boundary',
        time: DateTime.now().subtract(const Duration(minutes: 12)),
        severity: 'High',
        isRead: false,
      ),
      AlertItem(
        id: 'a2',
        cattleName: 'Lakshmi',
        type: 'Low Battery',
        message: 'Battery at 20% - charge recommended',
        time: DateTime.now().subtract(const Duration(hours: 2)),
        severity: 'Medium',
        isRead: true,
      ),
      AlertItem(
        id: 'a3',
        cattleName: 'Ganga',
        type: 'High Temperature',
        message: 'Temperature elevated to 39.4°C',
        time: DateTime.now().subtract(const Duration(hours: 5)),
        severity: 'Medium',
        isRead: false,
      ),
    ];
  }

  List<Cattle> get filteredCattle {
    return cattleList.where((c) {
      final matchesSearch = searchQuery.isEmpty ||
          c.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          c.tag.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesStatus = statusFilter == 'All' || c.status == statusFilter;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  void login() {
    isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    isLoggedIn = false;
    notifyListeners();
  }

  void selectCattle(String id) {
    selectedCattleId = id;
    notifyListeners();
  }

  void setSearch(String q) {
    searchQuery = q;
    notifyListeners();
  }

  void setStatusFilter(String f) {
    statusFilter = f;
    notifyListeners();
  }

  void markAlertRead(String id) {
    final a = alerts.firstWhere((x) => x.id == id);
    a.isRead = true;
    notifyListeners();
  }

  void dismissAlert(String id) {
    alerts.removeWhere((a) => a.id == id);
    notifyListeners();
  }
}
