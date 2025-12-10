import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:bookshelf_app/screens/home_screen.dart';
import 'package:bookshelf_app/controllers/book_controller.dart';
import 'package:bookshelf_app/models/book.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  // Inicializar SQLite FFI
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  testWidgets('HomeScreen ', (tester) async {
    final controller = BookController();
    controller.trendingBooks
        .add(Book(id: '1', title: 'Em Alta', author: 'Autor'));
    controller.newReleases
        .add(Book(id: '2', title: 'Lançamento', author: 'Autor'));

    await tester.pumpWidget(
      GetMaterialApp(
        home: HomeScreen(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Em alta'), findsOneWidget);
    expect(find.text('Lançamentos'), findsOneWidget);
    expect(find.text('Em Alta'), findsOneWidget);
    expect(find.text('Lançamento'), findsOneWidget);
  });
}
