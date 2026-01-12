import 'package:sqflite/sqflite.dart';
import 'db_helper.dart';
import '../../models/medical_record_model.dart';

class MedicalRecordRepository {
  static Future<List<MedicalRecord>> getRecords() async {
    final db = await DBHelper.database;
    final maps = await db.query('medical_records', orderBy: 'date DESC');
    return List.generate(maps.length, (i) => MedicalRecord.fromMap(maps[i]));
  }

  static Future<void> insertRecord(MedicalRecord record) async {
    final db = await DBHelper.database;
    await db.insert('medical_records', record.toMap());
  }

  static Future<void> updateRecord(MedicalRecord record) async {
    final db = await DBHelper.database;
    await db.update(
      'medical_records',
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  static Future<void> deleteRecord(int id) async {
    final db = await DBHelper.database;
    await db.delete('medical_records', where: 'id = ?', whereArgs: [id]);
  }
}
