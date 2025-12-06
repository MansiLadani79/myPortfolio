class ExperienceModel {
  final String id;
  final String company;
  final String position;
  final String description;
  final String startDate;
  final String? endDate;
  final bool isCurrent;
  final List<String> responsibilities;

  ExperienceModel({
    required this.id,
    required this.company,
    required this.position,
    required this.description,
    required this.startDate,
    this.endDate,
    required this.isCurrent,
    required this.responsibilities,
  });

  factory ExperienceModel.fromJson(Map<String, dynamic> json) {
    return ExperienceModel(
      id: json['id'] as String,
      company: json['company'] as String,
      position: json['position'] as String,
      description: json['description'] as String,
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String?,
      isCurrent: json['isCurrent'] as bool? ?? false,
      responsibilities: List<String>.from(json['responsibilities'] as List),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'company': company,
      'position': position,
      'description': description,
      'startDate': startDate,
      'endDate': endDate,
      'isCurrent': isCurrent,
      'responsibilities': responsibilities,
    };
  }
}

