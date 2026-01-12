import 'package:flutter/material.dart';
import '../doctor/appointment_db.dart';
import '../../models/appointment_model.dart';

class AppointmentHistoryPage extends StatefulWidget {
  const AppointmentHistoryPage({super.key});

  @override
  State<AppointmentHistoryPage> createState() => _AppointmentHistoryPageState();
}

class _AppointmentHistoryPageState extends State<AppointmentHistoryPage> {
  List<Appointment> appointments = [];

  final patientCtrl = TextEditingController();
  final doctorCtrl = TextEditingController();
  final dateCtrl = TextEditingController();
  final timeCtrl = TextEditingController();
  final notesCtrl = TextEditingController();

  Appointment? editing;

  @override
  void initState() {
    super.initState();
    loadAppointments();
  }

  Future<void> loadAppointments() async {
    final data = await AppointmentDB.getAppointments();
    setState(() => appointments = data);
  }

  void clearForm() {
    patientCtrl.clear();
    doctorCtrl.clear();
    dateCtrl.clear();
    timeCtrl.clear();
    notesCtrl.clear();
    editing = null;
  }

  InputDecoration _input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  /// ➕ ADD / ✏️ UPDATE
  Future<void> saveAppointment() async {
    final appt = Appointment(
      id: editing?.id,
      patientName: patientCtrl.text,
      doctorName: doctorCtrl.text,
      date: dateCtrl.text,
      time: timeCtrl.text,
      notes: notesCtrl.text,
    );

    if (editing == null) {
      await AppointmentDB.insert(appt);
    } else {
      await AppointmentDB.update(appt);
    }

    clearForm();
    loadAppointments();
    Navigator.pop(context);
  }

  /// ❌ DELETE
  Future<void> deleteAppointment(int id) async {
    await AppointmentDB.delete(id);
    loadAppointments();
  }

  /// ✏️ EDIT
  void editAppointment(Appointment appt) {
    editing = appt;
    patientCtrl.text = appt.patientName;
    doctorCtrl.text = appt.doctorName;
    dateCtrl.text = appt.date;
    timeCtrl.text = appt.time;
    notesCtrl.text = appt.notes;

    showFormDialog(title: 'Edit Appointment');
  }

  /// 🧾 FORM DIALOG
  void showFormDialog({required String title}) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(title),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: patientCtrl, decoration: _input('Patient Name', Icons.person)),
              const SizedBox(height: 10),
              TextField(controller: doctorCtrl, decoration: _input('Doctor Name', Icons.medical_services)),
              const SizedBox(height: 10),
              TextField(controller: dateCtrl, decoration: _input('Date', Icons.calendar_today)),
              const SizedBox(height: 10),
              TextField(controller: timeCtrl, decoration: _input('Time', Icons.access_time)),
              const SizedBox(height: 10),
              TextField(
                controller: notesCtrl,
                decoration: _input('Notes', Icons.note),
                maxLines: 2,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              clearForm();
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: saveAppointment,
            child: Text(editing == null ? 'Add' : 'Update'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointment History'),
        centerTitle: true,
      ),
      body: appointments.isEmpty
          ? const Center(child: Text('No appointments found'))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: appointments.length,
        itemBuilder: (_, i) {
          final appt = appointments[i];
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.event)),
              title: Text(
                appt.patientName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Doctor: ${appt.doctorName}\n${appt.date} • ${appt.time}\n${appt.notes}',
              ),
              isThreeLine: true,
              trailing: Wrap(
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => editAppointment(appt),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => deleteAppointment(appt.id!),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          clearForm();
          showFormDialog(title: 'Add Appointment');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
