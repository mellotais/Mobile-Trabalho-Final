import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/book.dart';

class GoogleBooksService {
  static const String _baseUrl = 'https://www.googleapis.com/books/v1';

  final Dio _dio = Dio(BaseOptions(baseUrl: _baseUrl));

  // Buscar livros
  Future<List<Book>> searchBooks(String query) async {
    try {
      final url = Uri.parse('$_baseUrl/volumes?q=$query&maxResults=20');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final items = data['items'] as List? ?? [];

        return items.map((item) => Book.fromGoogleBooks(item)).toList();
      }

      return [];
    } catch (e) {
      print('Erro ao buscar livros: $e');
      return [];
    }
  }

  // Livros em alta
  Future<List<Book>> getTrendingBooks() async {
    return searchBooks('bestseller fiction');
  }

  // Lançamentos
  Future<List<Book>> getNewReleases() async {
    try {
      final response = await _dio.get(
        '/volumes',
        queryParameters: {
          'q': 'subject:fiction',
          'orderBy': 'newest',
          'maxResults': 20,
        },
      );

      if (response.statusCode == 200) {
        final items = response.data['items'] as List? ?? [];

        return items.map((item) => Book.fromGoogleBooks(item)).toList();
      }

      return [];
    } catch (e) {
      print('Erro ao buscar lançamentos: $e');
      return [];
    }
  }
}
