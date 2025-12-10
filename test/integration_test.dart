import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:bookshelf_app/screens/home_screen.dart';
import 'package:bookshelf_app/controllers/book_controller.dart';
import 'package:bookshelf_app/models/book.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  testWidgets('Fluxo Home -> Biblioteca', (tester) async {
    final controller = BookController();
    controller.myLibrary
        .add(Book(id: '10', title: 'Outro Livro', author: 'Autor X'));

    await tester.pumpWidget(
      GetMaterialApp(
        home: HomeScreen(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Início'), findsOneWidget);

    // Verifica se livro da biblioteca existe
    expect(controller.myLibrary.length, 1);
    expect(controller.myLibrary[0].title, 'Outro Livro');
  });
}
