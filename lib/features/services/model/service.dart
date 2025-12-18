class Service {
  final String id;
  final String title;
  final String description;
  final String icon;
  final List<String> features;

  Service({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.features,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
      features: List<String>.from(json['features'] as List),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'icon': icon,
      'features': features,
    };
  }
}
