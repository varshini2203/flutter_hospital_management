import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../models/appointment_model.dart';

class AppointmentDB {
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
    final path = join(dbPath, 'appointments.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE appointments (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            patient_name TEXT NOT NULL,
            doctor_name TEXT NOT NULL,
            date TEXT NOT NULL,
            time TEXT NOT NULL,
            notes TEXT
          )
        ''');
      },
    );
  }

  /// CREATE
  static Future<int> insert(Appointment appointment) async {
    final db = await database;
    return db.insert('appointments', appointment.toMap());
  }

  /// READ
  static Future<List<Appointment>> getAppointments() async {
    final db = await database;
    final maps = await db.query(
      'appointments',
      orderBy: 'id DESC',
    );

    return maps.map((e) => Appointment.fromMap(e)).toList();
  }

  /// UPDATE
  static Future<int> update(Appointment appointment) async {
    final db = await database;
    return db.update(
      'appointments',
      appointment.toMap(),
      where: 'id = ?',
      whereArgs: [appointment.id],
    );
  }

  /// DELETE
  static Future<int> delete(int id) async {
    final db = await database;
    return db.delete(
      'appointments',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
