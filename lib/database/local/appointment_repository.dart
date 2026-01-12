import 'package:flutter_hospital_management/database/local/db_helper.dart';
import 'package:flutter_hospital_management/models/appointment_model.dart';

class AppointmentRepository {
  /// CREATE
  static Future<void> insert(Appointment appointment) async {
    final db = await DBHelper.database;
    await db.insert('appointments', appointment.toMap());
  }

  /// READ
  static Future<List<Appointment>> getAppointments() async {
    final db = await DBHelper.database;
    final result = await db.query(
      'appointments',
      orderBy: 'id DESC',
    );

    return result.map((e) => Appointment.fromMap(e)).toList();
  }

  /// UPDATE
  static Future<void> update(Appointment appointment) async {
    final db = await DBHelper.database;
    await db.update(
      'appointments',
      appointment.toMap(),
      where: 'id = ?',
      whereArgs: [appointment.id],
    );
  }

  /// DELETE
  static Future<void> delete(int id) async {
    final db = await DBHelper.database;
    await db.delete(
      'appointments',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
