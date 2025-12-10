import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/book.dart';

class DBHelper {
  // Singleton (para ter apenas uma conexão aberta)
  static final DBHelper instance = DBHelper._init();
  static Database? _database;

  DBHelper._init();

  // Pegar conexão
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('books.db');
    return _database!;
  }

  // Inicializar Banco
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  // Criar Tabela
  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE books (
      id TEXT PRIMARY KEY,
      title TEXT,
      author TEXT,
      thumbnail TEXT,
      description TEXT,
      page_count INTEGER,
      rating REAL,
      status TEXT
    )
    ''');
  }

  // Salvar ou Atualizar Livro
  Future<void> saveBook(Book book) async {
    final db = await instance.database;

    await db.insert(
      'books',
      book.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Listar todos os livros
  Future<List<Book>> getBooks() async {
    final db = await instance.database;

    final result = await db.query('books');

    return result.map((json) => Book.fromJson(json)).toList();
  }

  // Deletar Livro
  Future<void> deleteBook(String id) async {
    final db = await instance.database;

    await db.delete(
      'books',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Atualizar Status Específico
  Future<void> updateStatus(String id, String status) async {
    final db = await instance.database;

    await db.update(
      'books',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
