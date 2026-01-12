import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../models/medical_record_model.dart';

class MedicalRecordDB {
  static Database? _db;

  /// Get database instance
  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  /// Initialize database
  static Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'medical_records.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE medical_records (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            patientId INTEGER,
            description TEXT,
            date TEXT
          )
        ''');
      },
    );
  }

  /// CREATE
  static Future<int> insertRecord(MedicalRecord record) async {
    final db = await database;
    return await db.insert('medical_records', record.toMap());
  }

  /// READ
  static Future<List<MedicalRecord>> getRecords() async {
    final db = await database;
    final result = await db.query(
      'medical_records',
      orderBy: 'id DESC',
    );

    return result.map((e) => MedicalRecord.fromMap(e)).toList();
  }

  /// UPDATE
  static Future<int> updateRecord(MedicalRecord record) async {
    final db = await database;
    return await db.update(
      'medical_records',
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  /// DELETE
  static Future<int> deleteRecord(int id) async {
    final db = await database;
    return await db.delete(
      'medical_records',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
