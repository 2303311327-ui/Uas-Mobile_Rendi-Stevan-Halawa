class Berita {
  final String id;
  final String title;
  final String body;
  final String? imageUrl;
  final String? date;

  Berita({
    required this.id,
    required this.title,
    required this.body,
    this.imageUrl,
    this.date,
  });

  factory Berita.fromJson(Map<String, dynamic> json) {
    return Berita(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? 'No Title',
      body: json['body'] ?? json['summary'] ?? 'No Content',
      imageUrl: json['image_url'] ?? json['urlToImage'],
      date: json['created_at'] ?? json['publishedAt'],
    );
  }
}