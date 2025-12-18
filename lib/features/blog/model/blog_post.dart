class BlogPost {
  final String id;
  final String title;
  final String excerpt;
  final String content;
  final String imageUrl;
  final String category;
  final DateTime publishedDate;
  final int readTime;
  final List<String> tags;

  BlogPost({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.content,
    required this.imageUrl,
    required this.category,
    required this.publishedDate,
    required this.readTime,
    required this.tags,
  });

  factory BlogPost.fromJson(Map<String, dynamic> json) {
    return BlogPost(
      id: json['id'] as String,
      title: json['title'] as String,
      excerpt: json['excerpt'] as String,
      content: json['content'] as String,
      imageUrl: json['imageUrl'] as String,
      category: json['category'] as String,
      publishedDate: DateTime.parse(json['publishedDate'] as String),
      readTime: json['readTime'] as int,
      tags: List<String>.from(json['tags'] as List),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'excerpt': excerpt,
      'content': content,
      'imageUrl': imageUrl,
      'category': category,
      'publishedDate': publishedDate.toIso8601String(),
      'readTime': readTime,
      'tags': tags,
    };
  }
}
