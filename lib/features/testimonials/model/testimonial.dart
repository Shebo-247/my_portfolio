class Testimonial {
  final String id;
  final String name;
  final String role;
  final String company;
  final String message;
  final String avatarUrl;
  final double rating;

  Testimonial({
    required this.id,
    required this.name,
    required this.role,
    required this.company,
    required this.message,
    required this.avatarUrl,
    required this.rating,
  });

  factory Testimonial.fromJson(Map<String, dynamic> json) {
    return Testimonial(
      id: json['id'] as String,
      name: json['name'] as String,
      role: json['role'] as String,
      company: json['company'] as String,
      message: json['message'] as String,
      avatarUrl: json['avatarUrl'] as String,
      rating: (json['rating'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'company': company,
      'message': message,
      'avatarUrl': avatarUrl,
      'rating': rating,
    };
  }
}
