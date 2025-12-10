import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/book.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8000/api.php';

  // Salvar livro
  Future<bool> saveBook(Book book) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(book.toJson()),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Erro ao salvar livro: $e');
      return false;
    }
  }

  // Listar todos os livros salvos
  Future<List<Book>> getBooks() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Book.fromJson(json)).toList();
      }

      return [];
    } catch (e) {
      print('Erro ao buscar livros: $e');
      return [];
    }
  }

  // Deleta livro
  Future<bool> deleteBook(String id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl?id=$id'),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Erro ao deletar livro: $e');
      return false;
    }
  }

  // Atualiza status do livro
  Future<bool> updateStatus(String id, String status) async {
    try {
      final response = await http.put(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'id': id, 'status': status}),
      );

      return response.statusCode == 200;
    } catch (e) {
      print('Erro ao atualizar status: $e');
      return false;
    }
  }
}
