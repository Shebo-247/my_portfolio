class WorkProcess {
  final String id;
  final String title;
  final String description;
  final String icon;
  final int step;

  WorkProcess({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.step,
  });

  factory WorkProcess.fromJson(Map<String, dynamic> json) {
    return WorkProcess(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      icon: json['icon'] as String,
      step: json['step'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'icon': icon,
      'step': step,
    };
  }
}
