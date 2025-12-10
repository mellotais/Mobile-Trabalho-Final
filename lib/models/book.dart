class Book {
  final String id;
  final String title;
  final String author;
  final String? thumbnail;
  final String? description;
  final int? pageCount;
  final double? rating;
  String status;

  Book({
    required this.id,
    required this.title,
    required this.author,
    this.thumbnail,
    this.description,
    this.pageCount,
    this.rating,
    this.status = 'want_to_read',
  });

  // Converter de json da api
  factory Book.fromGoogleBooks(Map<String, dynamic> json) {
    final volumeInfo = json['volumeInfo'] ?? {};
    final authors = volumeInfo['authors'] as List?;

    return Book(
      id: json['id'] ?? '',
      title: volumeInfo['title'] ?? 'Sem título',
      author: authors?.join(', ') ?? 'Autor desconhecido',
      thumbnail: volumeInfo['imageLinks']?['thumbnail'],
      description: volumeInfo['description'],
      pageCount: volumeInfo['pageCount'],
      rating: volumeInfo['averageRating']?.toDouble(),
    );
  }

  // Converte json assim envia para servidor do php
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'thumbnail': thumbnail,
      'description': description,
      'page_count': pageCount,
      'rating': rating,
      'status': status,
    };
  }

  // Converte de json do servidor php
  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'],
      title: json['title'],
      author: json['author'],
      thumbnail: json['thumbnail'],
      description: json['description'],
      pageCount: json['page_count'] != null ? json['page_count'] as int : 0,
      rating: json['rating'] != null ? (json['rating'] as num).toDouble() : 0.0,
      status: json['status'] ?? 'want_to_read',
    );
  }
}
