class PortfolioItem {
  final String id;
  final String title;
  final String category;
  final String description;
  final String imageUrl;
  final List<String> tags;
  final String? liveUrl;
  final String? githubUrl;

  PortfolioItem({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.tags,
    this.liveUrl,
    this.githubUrl,
  });

  factory PortfolioItem.fromJson(Map<String, dynamic> json) {
    return PortfolioItem(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      tags: List<String>.from(json['tags'] as List),
      liveUrl: json['liveUrl'] as String?,
      githubUrl: json['githubUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'description': description,
      'imageUrl': imageUrl,
      'tags': tags,
      'liveUrl': liveUrl,
      'githubUrl': githubUrl,
    };
  }
}
