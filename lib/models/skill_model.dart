class SkillModel {
  final String id;
  final String name;
  final double proficiency; // 0.0 to 1.0
  final String category;
  final String icon;

  SkillModel({
    required this.id,
    required this.name,
    required this.proficiency,
    required this.category,
    required this.icon,
  });

  factory SkillModel.fromJson(Map<String, dynamic> json) {
    return SkillModel(
      id: json['id'] as String,
      name: json['name'] as String,
      proficiency: (json['proficiency'] as num).toDouble(),
      category: json['category'] as String,
      icon: json['icon'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'proficiency': proficiency,
      'category': category,
      'icon': icon,
    };
  }
}

