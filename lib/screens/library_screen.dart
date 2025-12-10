import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/book_controller.dart';
import 'home_screen.dart';
import '../widgets/compact_book_card.dart';

class LibraryScreen extends StatelessWidget {
  final BookController controller = Get.find<BookController>();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Minha Biblioteca',
              style: TextStyle(fontWeight: FontWeight.bold)),
          bottom: TabBar(
            indicatorColor: Theme.of(context).colorScheme.primary,
            tabs: [
              Tab(text: 'Quero Ler'),
              Tab(text: 'Lendo'),
              Tab(text: 'Lido'),
            ],
          ),
        ),
        body: RefreshIndicator(
          onRefresh: () => controller.loadLibrary(),
          child: Obx(() {
            if (controller.isLoadingLibrary.value) {
              return Center(child: CircularProgressIndicator());
            }

            return TabBarView(
              children: [
                _buildBookList(controller.getBooksByStatus('want_to_read')),
                _buildBookList(controller.getBooksByStatus('reading')),
                _buildBookList(controller.getBooksByStatus('read')),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _buildBookList(List<dynamic> books) {
    if (books.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.book_outlined, size: 80, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Nenhum livro aqui ainda',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.50,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: books.length,
      itemBuilder: (context, index) {
        return CompactBookCard(book: books[index]);
      },
    );
  }
}
