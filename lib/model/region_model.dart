class RegionModel {
  final String id;
  final String name;
  final String riskLevel;
  final int riskPercentage;
  final int congestionLevel;
  final List<String> activeFactors;
  final String prediction;
  final int minutesToImpact;
  final int monitoredRoutes;
  final int activeAlerts;

  const RegionModel({
    required this.id,
    required this.name,
    required this.riskLevel,
    required this.riskPercentage,
    required this.congestionLevel,
    required this.activeFactors,
    required this.prediction,
    required this.minutesToImpact,
    required this.monitoredRoutes,
    required this.activeAlerts,
  });
}
