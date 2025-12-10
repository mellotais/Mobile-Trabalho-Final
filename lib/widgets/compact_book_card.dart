import 'package:flutter/material.dart';
import '../models/book.dart';

class CompactBookCard extends StatelessWidget {
  final Book book;

  const CompactBookCard({Key? key, required this.book}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // CAPA
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: AspectRatio(
            aspectRatio: 0.65,
            child: Image.network(
              book.thumbnail ??
                  'https://books.google.com/books/content?id=none&printsec=frontcover&img=1&zoom=1',
              fit: BoxFit.cover,
            ),
          ),
        ),

        const SizedBox(height: 6),

        // TÍTULO
        Text(
          book.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 3),
      ],
    );
  }
}
