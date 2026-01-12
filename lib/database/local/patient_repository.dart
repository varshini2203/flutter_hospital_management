import 'package:sqflite/sqflite.dart';
import 'db_helper.dart';

class PatientRepository {
  static Future<List<Map<String, dynamic>>> getAll() async {
    final db = await DBHelper.database;
    return await db.query('patients', orderBy: 'name');
  }

  static Future<void> insert(Map<String, dynamic> patient) async {
    final db = await DBHelper.database;
    await db.insert('patients', patient);
  }

  static Future<void> update(int id, Map<String, dynamic> patient) async {
    final db = await DBHelper.database;
    await db.update('patients', patient, where: 'id = ?', whereArgs: [id]);
  }

  static Future<void> delete(int id) async {
    final db = await DBHelper.database;
    await db.delete('patients', where: 'id = ?', whereArgs: [id]);
  }
}
