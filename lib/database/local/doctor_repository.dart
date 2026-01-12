import 'package:sqflite/sqflite.dart';
import 'db_helper.dart';

class DoctorRepository {
  static Future<List<Map<String, dynamic>>> getAll() async {
    final db = await DBHelper.database;
    return await db.query('doctors', orderBy: 'name');
  }

  static Future<void> insert(Map<String, dynamic> doctor) async {
    final db = await DBHelper.database;
    await db.insert('doctors', doctor);
  }

  static Future<void> update(int id, Map<String, dynamic> doctor) async {
    final db = await DBHelper.database;
    await db.update('doctors', doctor, where: 'id = ?', whereArgs: [id]);
  }

  static Future<void> delete(int id) async {
    final db = await DBHelper.database;
    await db.delete('doctors', where: 'id = ?', whereArgs: [id]);
  }
}
