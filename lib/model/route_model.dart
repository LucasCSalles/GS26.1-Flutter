class RouteModel {
  final String id;
  final String name;
  final String origin;
  final String destination;
  final int estimatedMinutes;
  final int congestionProbability;
  final int stabilityRating;
  final String riskLevel;
  final List<String> riskFactors;
  final String recommendation;
  final String? alternativeName;
  final int? alternativeMinutes;
  final int? alternativeProbability;
  final String region;

  const RouteModel({
    required this.id,
    required this.name,
    required this.origin,
    required this.destination,
    required this.estimatedMinutes,
    required this.congestionProbability,
    required this.stabilityRating,
    required this.riskLevel,
    required this.riskFactors,
    required this.recommendation,
    this.alternativeName,
    this.alternativeMinutes,
    this.alternativeProbability,
    required this.region,
  });
}
