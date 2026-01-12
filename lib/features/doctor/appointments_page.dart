import 'package:flutter/material.dart';
import 'appointment_db.dart';
import '../../models/appointment_model.dart';

class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({super.key});

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  final patientCtrl = TextEditingController();
  final doctorCtrl = TextEditingController();
  final dateCtrl = TextEditingController();
  final timeCtrl = TextEditingController();
  final notesCtrl = TextEditingController();

  List<Appointment> appointments = [];
  Appointment? editing;

  @override
  void initState() {
    super.initState();
    loadAppointments();
  }

  Future<void> loadAppointments() async {
    appointments = await AppointmentDB.getAppointments();
    setState(() {});
  }

  Future<void> saveAppointment() async {
    if (patientCtrl.text.isEmpty ||
        doctorCtrl.text.isEmpty ||
        dateCtrl.text.isEmpty ||
        timeCtrl.text.isEmpty) return;

    final appt = Appointment(
      id: editing?.id,
      patientName: patientCtrl.text,
      doctorName: doctorCtrl.text,
      date: dateCtrl.text,
      time: timeCtrl.text,
      notes: notesCtrl.text,
    );

    editing == null
        ? await AppointmentDB.insert(appt)
        : await AppointmentDB.update(appt);

    clearForm();
    loadAppointments();
  }

  Future<void> deleteAppointment(int id) async {
    await AppointmentDB.delete(id);
    loadAppointments();
  }

  void clearForm() {
    patientCtrl.clear();
    doctorCtrl.clear();
    dateCtrl.clear();
    timeCtrl.clear();
    notesCtrl.clear();
    editing = null;
  }

  void editAppointment(Appointment appt) {
    patientCtrl.text = appt.patientName;
    doctorCtrl.text = appt.doctorName;
    dateCtrl.text = appt.date;
    timeCtrl.text = appt.time;
    notesCtrl.text = appt.notes;
    editing = appt;
  }

  /// 🔵 INPUT WITH BLUE ICON
  InputDecoration input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: const Color(0xFF4A90E2)),
      filled: true,
      fillColor: const Color(0xFFE3F2FD),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointments'),
        backgroundColor: const Color(0xFF4A90E2),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// FORM
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      editing == null
                          ? 'Book Appointment'
                          : 'Update Appointment',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4A90E2),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: patientCtrl,
                      decoration:
                      input('Patient Name', Icons.person),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: doctorCtrl,
                      decoration:
                      input('Doctor Name', Icons.medical_services),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: dateCtrl,
                      decoration:
                      input('Date', Icons.calendar_today),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: timeCtrl,
                      decoration:
                      input('Time', Icons.access_time),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: notesCtrl,
                      decoration:
                      input('Notes', Icons.note),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        icon: Icon(
                          editing == null ? Icons.add : Icons.update,
                          color: Colors.white,
                        ),
                        label: Text(
                          editing == null
                              ? 'Add Appointment'
                              : 'Update Appointment',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          const Color(0xFF4A90E2),
                        ),
                        onPressed: saveAppointment,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// LIST
            Expanded(
              child: appointments.isEmpty
                  ? const Center(child: Text('No appointments'))
                  : ListView.builder(
                itemCount: appointments.length,
                itemBuilder: (_, index) {
                  final appt = appointments[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFF4A90E2),
                        child: Icon(Icons.event,
                            color: Colors.white),
                      ),
                      title: Text(
                        appt.patientName,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Doctor: ${appt.doctorName}\n'
                            '${appt.date} • ${appt.time}\n'
                            '${appt.notes}',
                      ),
                      isThreeLine: true,
                      trailing: Wrap(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit,
                                color: Color(0xFF4A90E2)),
                            onPressed: () =>
                                editAppointment(appt),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete,
                                color: Colors.red),
                            onPressed: () =>
                                deleteAppointment(appt.id!),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
