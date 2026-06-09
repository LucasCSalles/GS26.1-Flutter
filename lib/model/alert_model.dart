class AlertModel {
  final String id;
  final String title;
  final String description;
  final String type;
  final String severity;
  final String region;
  final String timeAgo;
  final bool isActive;

  const AlertModel({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.severity,
    required this.region,
    required this.timeAgo,
    this.isActive = true,
  });
}
