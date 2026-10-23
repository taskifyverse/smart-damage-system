class DamageReport {
  final int id;
  final String address;
  final String? description;
  final String? imagePath;
  final double latitude;
  final double longitude;

  final String prediction;
  final double confidence;

  final String buildingType;
  final String locationSensitivity;
  final String observedCondition;

  final int reportFrequency;

  final double priorityScore;
  final String priorityLevel;

  final String? createdAt;
  final String status;
  DamageReport({
    required this.id,
    required this.address,
    this.description,
    this.imagePath,
    required this.latitude,
    required this.longitude,
    required this.prediction,
    required this.confidence,
    required this.buildingType,
    required this.locationSensitivity,
    required this.observedCondition,
    required this.reportFrequency,
    required this.priorityScore,
    required this.priorityLevel,
    this.createdAt,
    required this.status,
  });

  factory DamageReport.fromJson(Map<String, dynamic> json) {
    return DamageReport(
      id: json['id'] ?? 0,

      address: json['address'] ?? '',
      description: json['description']?.toString(),
      imagePath: json['image_path']?.toString(),

      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),

      prediction: json['prediction'] ?? 'Unknown',
      confidence: (json['confidence'] ?? 0).toDouble(),

      buildingType: json['building_type'] ?? 'Unknown',

      locationSensitivity:
          json['location_sensitivity'] ?? 'Unknown',

      observedCondition:
          json['observed_condition'] ?? 'Unknown',

      reportFrequency:
          json['report_frequency'] ?? 1,

      priorityScore:
          (json['priority_score'] ?? 0).toDouble(),

      priorityLevel:
          json['priority_level'] ?? 'Normal',

      createdAt: json['created_at'],
      status: json['status'] ?? 'Pending',
    );
  }
}