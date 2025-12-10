import 'package:bookshelf_app/widgets/compact_book_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/book_controller.dart';
import 'home_screen.dart';

class SearchScreen extends StatelessWidget {
  final BookController controller = Get.find<BookController>();
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: searchController,
          autofocus: true,
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Buscar livros...',
            hintStyle: TextStyle(color: Colors.grey),
            border: InputBorder.none,
            suffixIcon: IconButton(
              icon: Icon(Icons.clear),
              onPressed: () {
                searchController.clear();
                controller.searchResults.clear();
              },
            ),
          ),
          onSubmitted: (query) => controller.searchBooks(query),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () => controller.searchBooks(searchController.text),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isSearching.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.searchResults.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search, size: 80, color: Colors.grey),
                SizedBox(height: 16),
                Text(
                  'Busque por livros',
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
          itemCount: controller.searchResults.length,
          itemBuilder: (context, index) {
            final book = controller.searchResults[index];
            return CompactBookCard(book: book);
          },
        );
      }),
    );
  }
}
