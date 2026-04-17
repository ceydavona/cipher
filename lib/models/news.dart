// Haber modeli
class News {
  final String title, description, url, source;
  final String? imageUrl;
  final DateTime publishedAt;

  News({
    required this.title,
    required this.description,
    required this.url,
    this.imageUrl,
    required this.source,
    required this.publishedAt,
  });

  // Gelen JSON'u Objeye çevir
  factory News.fromJson(Map<String, dynamic> j) => News(
    title: j['title'] ?? 'Untitled',
    description: j['description'] ?? 'No description',
    url: j['url'] ?? '',
    imageUrl: j['urlToImage'],
    source: j['source'] is Map
        ? (j['source']['name'] ?? 'Unknown')
        : (j['source'] ?? 'Unknown'),
    publishedAt: DateTime.parse(
      j['publishedAt'] ?? DateTime.now().toIso8601String(),
    ),
  );

  // Diske yazmak için Objeyi JSON'a çevir
  Map<String, dynamic> toJson() => {
    'title': title,
    'description': description,
    'url': url,
    'urlToImage': imageUrl,
    'source': source,
    'publishedAt': publishedAt.toIso8601String(),
  };
}
