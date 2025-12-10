import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/book_controller.dart';
import '../models/book.dart';

class BookDetailScreen extends StatelessWidget {
  final BookController controller = Get.find<BookController>();

  @override
  Widget build(BuildContext context) {
    final Book book = Get.arguments;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: book.thumbnail != null
                  ? Image.network(
                      book.thumbnail!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: Colors.grey[800],
                        child: Icon(Icons.book, size: 100),
                      ),
                    )
                  : Container(
                      color: Colors.grey[800],
                      child: Icon(Icons.book, size: 100),
                    ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    book.author,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  SizedBox(height: 16),
                  if (book.rating != null)
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 20),
                        SizedBox(width: 4),
                        Text(
                          book.rating.toString(),
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  if (book.pageCount != null) ...[
                    SizedBox(height: 8),
                    Text(
                      '${book.pageCount} páginas',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                  SizedBox(height: 24),
                  Text(
                    'Descrição',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    book.description ?? 'Sem descrição disponível',
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                  SizedBox(height: 32),
                  Obx(() {
                    final isInLibrary = controller.isInLibrary(book.id);

                    if (isInLibrary) {
                      return Column(
                        children: [
                          Text(
                            'Já está na sua biblioteca!',
                            style: TextStyle(color: Colors.green),
                          ),
                          SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () =>
                                controller.removeFromLibrary(book.id),
                            icon: Icon(Icons.delete),
                            label: Text('Remover da Biblioteca'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              minimumSize: Size(double.infinity, 50),
                            ),
                          ),
                        ],
                      );
                    }

                    return Column(
                      children: [
                        ElevatedButton.icon(
                          onPressed: () =>
                              _showAddDialog(context, book, 'want_to_read'),
                          icon: Icon(Icons.bookmark),
                          label: Text('Quero Ler'),
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(double.infinity, 50),
                          ),
                        ),
                        SizedBox(height: 12),
                        ElevatedButton.icon(
                          onPressed: () =>
                              _showAddDialog(context, book, 'reading'),
                          icon: Icon(Icons.menu_book),
                          label: Text('Estou Lendo'),
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(double.infinity, 50),
                          ),
                        ),
                        SizedBox(height: 12),
                        ElevatedButton.icon(
                          onPressed: () =>
                              _showAddDialog(context, book, 'read'),
                          icon: Icon(Icons.check_circle),
                          label: Text('Já Li'),
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(double.infinity, 50),
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddDialog(BuildContext context, Book book, String status) {
    Get.dialog(
      AlertDialog(
        title: Text('Adicionar à Biblioteca'),
        content: Text('Adicionar "${book.title}" à sua biblioteca?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              controller.addToLibrary(book, status);
              Get.back();
              Get.back(); // Voltar para tela anterior
            },
            child: Text('Adicionar'),
          ),
        ],
      ),
    );
  }
}
