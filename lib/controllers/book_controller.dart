import 'package:get/get.dart';
import '../models/book.dart';
import '../services/google_books_service.dart';
import '../services/db_helper.dart';

class BookController extends GetxController {
  final GoogleBooksService _googleService = GoogleBooksService();

  // Listas observáveis
  var trendingBooks = <Book>[].obs;
  var searchResults = <Book>[].obs;
  var myLibrary = <Book>[].obs;
  var newReleases = <Book>[].obs;

  // Estados
  var isLoadingTrending = false.obs;
  var isSearching = false.obs;
  var isLoadingLibrary = false.obs;
  var isLoadingNew = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadTrendingBooks();
    loadLibrary();
    loadNewReleases();
  }

  // Carregar em alta
  Future<void> loadTrendingBooks() async {
    try {
      isLoadingTrending.value = true;
      trendingBooks.value = await _googleService.getTrendingBooks();
    } finally {
      isLoadingTrending.value = false;
    }
  }

  // Carregar lançamentos
  Future<void> loadNewReleases() async {
    try {
      isLoadingNew.value = true;
      final books = await _googleService.getNewReleases();
      newReleases.value = books;
    } catch (e) {
      print('Erro ao carregar lançamentos: $e');
      Get.snackbar(
        'Erro',
        'Não foi possível carregar lançamentos',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoadingNew.value = false;
    }
  }

  // Buscar
  Future<void> searchBooks(String query) async {
    if (query.isEmpty) return;
    try {
      isSearching.value = true;
      searchResults.value = await _googleService.searchBooks(query);
    } finally {
      isSearching.value = false;
    }
  }

  // Carregar biblioteca (SQLite)
  Future<void> loadLibrary() async {
    try {
      isLoadingLibrary.value = true;
      myLibrary.value = await DBHelper.instance.getBooks();
    } catch (e) {
      print("Erro ao carregar banco: $e");
    } finally {
      isLoadingLibrary.value = false;
    }
  }

  // Adicionar livro
  Future<void> addToLibrary(Book book, String status) async {
    try {
      book.status = status;
      await DBHelper.instance.saveBook(book);

      await loadLibrary();

      Get.snackbar('Sucesso', 'Livro salvo na biblioteca!');
    } catch (e) {
      print("Erro ao salvar: $e");
      Get.snackbar('Erro', 'Falha ao salvar o livro.');
    }
  }

  // Remover livro
  Future<void> removeFromLibrary(String id) async {
    await DBHelper.instance.deleteBook(id);
    await loadLibrary();
    Get.snackbar('Removido', 'Livro removido da biblioteca');
  }

  // Atualizar status
  Future<void> updateStatus(String id, String status) async {
    await DBHelper.instance.updateStatus(id, status);
    await loadLibrary();
  }

  // Helpers
  bool isInLibrary(String id) {
    return myLibrary.any((book) => book.id == id);
  }

  List<Book> getBooksByStatus(String status) {
    return myLibrary.where((book) => book.status == status).toList();
  }
}
