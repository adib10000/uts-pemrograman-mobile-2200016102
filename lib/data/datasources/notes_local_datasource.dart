import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter/foundation.dart';
import '../../domain/entities/note.dart';
import '../../domain/entities/user.dart';

abstract class NotesLocalDataSource {
  Future<Database> get database;
  Future<void> initDatabase();
  Future<List<Note>> getNotes();
  Future<Note?> getNote(String id);
  Future<Note> addNote(Note note);
  Future<Note> updateNote(Note note);
  Future<void> deleteNote(String id);
  Future<List<Note>> searchNotes(String query);
  Future<User?> getUser(String email);
  Future<User> addUser(User user);
}

class NotesLocalDataSourceImpl implements NotesLocalDataSource {
  Database? _database;
  // In-memory stores for web (sqflite not available on web)
  final List<Map<String, dynamic>> _notesStore = [];
  final List<Map<String, dynamic>> _usersStore = [];

  @override
  Future<Database> get database async {
    if (kIsWeb) {
      throw Exception('Database is not available on web');
    }
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'notes.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Handle migrations if needed
  }

  @override
  Future<void> initDatabase() async {
    if (kIsWeb) {
      // nothing to initialize for in-memory store
      _notesStore.clear();
      _usersStore.clear();
      return;
    }
    await database;
  }

  @override
  Future<List<Note>> getNotes() async {
    if (kIsWeb) {
      final maps = List<Map<String, dynamic>>.from(_notesStore);
      maps.sort((a, b) => b['updated_at'].compareTo(a['updated_at']));
      return maps.map((map) => Note.fromJson(map)).toList();
    }
    final db = await database;
    final maps = await db.query('notes', orderBy: 'updated_at DESC');
    return maps.map((map) => Note.fromJson(map)).toList();
  }

  @override
  Future<Note?> getNote(String id) async {
    if (kIsWeb) {
      final maps = _notesStore.where((m) => m['id'] == id).toList();
      if (maps.isNotEmpty) return Note.fromJson(maps.first);
      return null;
    }
    final db = await database;
    final maps = await db.query('notes', where: 'id = ?', whereArgs: [id]);
    if (maps.isNotEmpty) {
      return Note.fromJson(maps.first);
    }
    return null;
  }

  @override
  Future<Note> addNote(Note note) async {
    if (kIsWeb) {
      _notesStore.add(note.toJson());
      return note;
    }
    final db = await database;
    await db.insert('notes', note.toJson());
    return note;
  }

  @override
  Future<Note> updateNote(Note note) async {
    if (kIsWeb) {
      final idx = _notesStore.indexWhere((m) => m['id'] == note.id);
      if (idx != -1) {
        _notesStore[idx] = note.toJson();
      }
      return note;
    }
    final db = await database;
    await db.update(
      'notes',
      note.toJson(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
    return note;
  }

  @override
  Future<void> deleteNote(String id) async {
    if (kIsWeb) {
      _notesStore.removeWhere((m) => m['id'] == id);
      return;
    }
    final db = await database;
    await db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<List<Note>> searchNotes(String query) async {
    if (kIsWeb) {
      final maps = _notesStore.where((m) {
        final title = (m['title'] ?? '') as String;
        final content = (m['content'] ?? '') as String;
        return title.contains(query) || content.contains(query);
      }).toList();
      maps.sort((a, b) => b['updated_at'].compareTo(a['updated_at']));
      return maps.map((map) => Note.fromJson(map)).toList();
    }
    final db = await database;
    final maps = await db.query(
      'notes',
      where: 'title LIKE ? OR content LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'updated_at DESC',
    );
    return maps.map((map) => Note.fromJson(map)).toList();
  }

  @override
  Future<User?> getUser(String email) async {
    if (kIsWeb) {
      final maps = _usersStore.where((m) => m['email'] == email).toList();
      if (maps.isNotEmpty) return User.fromJson(maps.first);
      return null;
    }
    final db = await database;
    final maps =
        await db.query('users', where: 'email = ?', whereArgs: [email]);
    if (maps.isNotEmpty) {
      return User.fromJson(maps.first);
    }
    return null;
  }

  @override
  Future<User> addUser(User user) async {
    if (kIsWeb) {
      _usersStore.add(user.toJson());
      return user;
    }
    final db = await database;
    await db.insert('users', user.toJson());
    return user;
  }
}
