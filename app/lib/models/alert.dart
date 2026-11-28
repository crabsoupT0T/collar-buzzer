class AlertItem {
  final String id;
  final String cattleName;
  final String type;
  final String message;
  final DateTime time;
  final String severity;
  bool isRead;

  AlertItem({
    required this.id,
    required this.cattleName,
    required this.type,
    required this.message,
    required this.time,
    required this.severity,
    this.isRead = false,
  });
}
