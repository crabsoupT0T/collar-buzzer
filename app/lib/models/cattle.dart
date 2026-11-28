class Cattle {
  final String id;
  final String name;
  final String tag;
  final double latitude;
  final double longitude;
  final int battery;
  final double temperature;
  final String activity;
  final String status;
  final DateTime lastSeen;

  Cattle({
    required this.id,
    required this.name,
    required this.tag,
    required this.latitude,
    required this.longitude,
    required this.battery,
    required this.temperature,
    required this.activity,
    required this.status,
    required this.lastSeen,
  });
}
