import 'package:flutter/material.dart';
import 'package:flutter_hospital_management/models/appointment_model.dart';
import 'package:flutter_hospital_management/features/doctor/appointment_db.dart';

class ManageAppointmentPage extends StatefulWidget {
  const ManageAppointmentPage({super.key});

  @override
  State<ManageAppointmentPage> createState() => _ManageAppointmentPageState();
}

class _ManageAppointmentPageState extends State<ManageAppointmentPage> {
  List<Appointment> appointments = [];

  final patientCtrl = TextEditingController();
  final doctorCtrl = TextEditingController();
  final dateCtrl = TextEditingController();
  final timeCtrl = TextEditingController();
  final notesCtrl = TextEditingController();

  Appointment? editingAppointment;

  @override
  void initState() {
    super.initState();
    loadAppointments();
  }

  Future<void> loadAppointments() async {
    appointments = await AppointmentDB.getAppointments();
    setState(() {});
  }

  InputDecoration _input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  void openEditDialog(Appointment a) {
    editingAppointment = a;
    patientCtrl.text = a.patientName;
    doctorCtrl.text = a.doctorName;
    dateCtrl.text = a.date;
    timeCtrl.text = a.time;
    notesCtrl.text = a.notes;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Edit Appointment'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: patientCtrl, decoration: _input('Patient Name', Icons.person)),
              const SizedBox(height: 12),
              TextField(controller: doctorCtrl, decoration: _input('Doctor Name', Icons.medical_services)),
              const SizedBox(height: 12),
              TextField(controller: dateCtrl, decoration: _input('Date', Icons.calendar_today)),
              const SizedBox(height: 12),
              TextField(controller: timeCtrl, decoration: _input('Time', Icons.access_time)),
              const SizedBox(height: 12),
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
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await AppointmentDB.update(
                Appointment(
                  id: editingAppointment!.id,
                  patientName: patientCtrl.text,
                  doctorName: doctorCtrl.text,
                  date: dateCtrl.text,
                  time: timeCtrl.text,
                  notes: notesCtrl.text,
                ),
              );

              Navigator.pop(context);
              clearForm();
              loadAppointments();
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void clearForm() {
    patientCtrl.clear();
    doctorCtrl.clear();
    dateCtrl.clear();
    timeCtrl.clear();
    notesCtrl.clear();
    editingAppointment = null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Appointments'),
        centerTitle: true,
      ),
      body: appointments.isEmpty
          ? const Center(
        child: Text(
          'No Appointments Found',
          style: TextStyle(fontSize: 16),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: appointments.length,
        itemBuilder: (_, index) {
          final a = appointments[index];
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.event),
              ),
              title: Text(
                a.patientName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Doctor: ${a.doctorName}\n${a.date} • ${a.time}',
              ),
              isThreeLine: true,
              trailing: Wrap(
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => openEditDialog(a),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await AppointmentDB.delete(a.id!);
                      loadAppointments();
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
