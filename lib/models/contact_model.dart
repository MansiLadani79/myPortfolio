class ContactModel {
  final String id;
  final String type; // email, phone, linkedin, github, twitter, etc.
  final String value;
  final String icon;
  final String? url;

  ContactModel({
    required this.id,
    required this.type,
    required this.value,
    required this.icon,
    this.url,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) {
    return ContactModel(
      id: json['id'] as String,
      type: json['type'] as String,
      value: json['value'] as String,
      icon: json['icon'] as String,
      url: json['url'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'value': value,
      'icon': icon,
      'url': url,
    };
  }
}

