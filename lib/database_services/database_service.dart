import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/task.dart';

class DatabaseService {
  //

  static DatabaseService instance = DatabaseService.init();

  DatabaseService.init();

  Database? database;

  // =========================
  // Database Getter
  // =========================
  Future<Database> get getDatabase async {
    if (database != null) return database!;
    database = await initDB('kanban_database.db');
    return database!;
  }

  // =========================
  // Init DB
  // =========================
  Future<Database> initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: createDB,
    );
  }

  // =========================
  // Create Table
  // =========================
  Future<void> createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE task (
        id INTEGER PRIMARY KEY,
        title TEXT,
        notes TEXT,
        status TEXT,
        tags TEXT,
        name TEXT,
        iso_country_name_code TEXT,
        iso_code TEXT,
        phone_number TEXT,
        email TEXT,
        address TEXT,
        company TEXT,
        created_at TEXT,
        updated_at TEXT
      )
    ''');
  }

  // =========================
  // INSERT
  // =========================
  Future<int> insertTask(TaskData task) async {
    final db = await instance.getDatabase;

    return await db.insert(
      'task',
      toDb(task),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // =========================
  // READ (Single)
  // =========================
  Future<TaskData?> getTaskById(int id) async {
    final db = await instance.getDatabase;

    final result = await db.query(
      'task',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (result.isNotEmpty) {
      return fromDb(result.first);
    }
    return null;
  }

  // =========================
  // READ (Single)
  // =========================
  Future<TaskData?> getTaskByCreatedAt(String createdAt) async {
    final db = await instance.getDatabase;

    final result = await db.query(
      'task',
      where: 'created_at = ?',
      whereArgs: [createdAt],
    );

    if (result.isNotEmpty) {
      return fromDb(result.first);
    }
    return null;
  }

  // =========================
  // READ (Single)
  // =========================
  Future<TaskData?> getTaskByUpdatedAt(String updatedAt) async {
    final db = await instance.getDatabase;

    final result = await db.query(
      'task',
      where: 'updated_at = ?',
      whereArgs: [updatedAt],
    );

    if (result.isNotEmpty) {
      return fromDb(result.first);
    }
    return null;
  }

  // =========================
  // READ (All)
  // =========================
  Future<List<TaskData>> getAllTasks({String? order}) async {
    final db = await instance.getDatabase;

    final result = await db.query(
      'task',
      orderBy: 'created_at ${order}',
    );

    return result.map(fromDb).toList();
  }

  // =========================
  // READ (Pagination)
  // =========================
  Future<List<TaskData>> getAllTasksByPagination({
    int page = 1,
    int limit = 5,
    String order = 'DESC',
  }) async {
    final db = await instance.getDatabase;

    final offset = (page - 1) * limit;

    final result = await db.query(
      'task',
      orderBy: 'created_at $order',
      limit: limit,
      offset: offset,
    );

    return result.map(fromDb).toList();
  }

  // =========================
  // READ (Count)
  // =========================
  Future<int> getTotalTaskCount() async {
    final db = await instance.getDatabase;

    final result = await db.rawQuery('SELECT COUNT(*) as count FROM task');
    return Sqflite.firstIntValue(result) ?? 0;
  }

  // =========================
  // READ (Pages)
  // =========================
  Future<int> getTotalPages({
    int limit = 5,
  }) async {
    final int totalTasks = await getTotalTaskCount();
    final int totalPages = (totalTasks / limit).ceil();
    return totalPages;
  }

  // =========================
  // UPDATE
  // =========================
  Future<int> updateTask(TaskData task) async {
    final db = await instance.getDatabase;

    return await db.update(
      'task',
      toDb(task),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  // =========================
  // DELETE (Single)
  // =========================
  Future<int> deleteTask(int id) async {
    final db = await instance.getDatabase;

    return await db.delete(
      'task',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // =========================
  // DELETE (All)
  // =========================
  Future<int> deleteAllTasks() async {
    final db = await instance.getDatabase;
    return await db.delete('task');
  }

  // =========================
  // DB → MODEL
  // =========================
  TaskData fromDb(Map<String, dynamic> json) {
    return TaskData(
      id: json['id'],
      title: json['title'],
      notes: json['notes'],
      status: json['status'],
      tags: json['tags'] != null
          ? List<String>.from(jsonDecode(json['tags']))
          : null,
      name: json['name'],
      isoCountryNameCode: json['iso_country_name_code'],
      isoCode: json['iso_code'],
      phoneNumber: json['phone_number'],
      email: json['email'],
      address: json['address'],
      company: json['company'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  // =========================
  // MODEL → DB
  // =========================
  Map<String, dynamic> toDb(TaskData task) {
    return {
      'id': task.id,
      'title': task.title,
      'notes': task.notes,
      'status': task.status,
      'tags': task.tags != null ? jsonEncode(task.tags) : null,
      'name': task.name,
      'iso_country_name_code': task.isoCountryNameCode,
      'iso_code': task.isoCode,
      'phone_number': task.phoneNumber,
      'email': task.email,
      'address': task.address,
      'company': task.company,
      'created_at': task.createdAt,
      'updated_at': task.updatedAt,
    };
  }

  // =========================
  // CLOSE DB
  // =========================
  Future close() async {
    final db = await instance.getDatabase;
    db.close();
  }
}
