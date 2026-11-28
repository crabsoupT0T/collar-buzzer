import 'package:flutter/material.dart';
import '../models/cattle.dart';
import '../models/alert.dart';

class AppState extends ChangeNotifier {
  bool isLoggedIn = false;
  List<Cattle> cattleList = [];
  List<AlertItem> alerts = [];
  String selectedCattleId = '';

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
      ),
      AlertItem(
        id: 'a2',
        cattleName: 'Lakshmi',
        type: 'Low Battery',
        message: 'Battery at 20% - charge recommended',
        time: DateTime.now().subtract(const Duration(hours: 2)),
        severity: 'Medium',
      ),
    ];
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
}
