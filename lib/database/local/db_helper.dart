import 'dart:io';
import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../../models/medical_record_model.dart';

class DBHelper {
  static Database? _db;

  /// INIT DATABASE (call once in main)
  static Future<void> init() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    final dbPath = join(await databaseFactory.getDatabasesPath(), 'hospital.db');

    _db = await databaseFactory.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(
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
      ),
    );
  }

  static Database get database {
    if (_db == null) {
      throw Exception('Database not initialized. Call DBHelper.init() first.');
    }
    return _db!;
  }

  // ===================== CRUD =====================

  static Future<List<MedicalRecord>> getRecords() async {
    final result = await database.query('medical_records');
    return result.map((e) => MedicalRecord.fromMap(e)).toList();
  }

  static Future<int> insertRecord(MedicalRecord record) async {
    return await database.insert('medical_records', record.toMap());
  }

  static Future<int> updateRecord(MedicalRecord record) async {
    return await database.update(
      'medical_records',
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  static Future<int> deleteRecord(int id) async {
    return await database.delete(
      'medical_records',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
