class ProjectModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String? githubUrl;
  final String? liveUrl;
  final List<String> technologies;
  final String category;
  final List<String> screenshots;
  final String? detailedDescription;
  final List<String> features;

  ProjectModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.githubUrl,
    this.liveUrl,
    required this.technologies,
    required this.category,
    this.screenshots = const [],
    this.detailedDescription,
    this.features = const [],
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      githubUrl: json['githubUrl'] as String?,
      liveUrl: json['liveUrl'] as String?,
      technologies: List<String>.from(json['technologies'] as List),
      category: json['category'] as String,
      screenshots: json['screenshots'] != null
          ? List<String>.from(json['screenshots'] as List)
          : [],
      detailedDescription: json['detailedDescription'] as String?,
      features: json['features'] != null
          ? List<String>.from(json['features'] as List)
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'githubUrl': githubUrl,
      'liveUrl': liveUrl,
      'technologies': technologies,
      'category': category,
      'screenshots': screenshots,
      'detailedDescription': detailedDescription,
      'features': features,
    };
  }
}

