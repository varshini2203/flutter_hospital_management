// lib/features/doctor/doctor_dashboard.dart
import 'package:flutter/material.dart';
import '../auth/role_selection_page.dart';
import 'appointments_page.dart';

import 'manage_appointment_page.dart';
import 'medical_records_page.dart';
import 'patient_records_page.dart';
import 'write_prescription_page.dart';

class DoctorDashboard extends StatelessWidget {
  const DoctorDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctor Dashboard'),backgroundColor:Colors.lightBlueAccent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const RoleSelectionPage()),
            );
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          children: [
            DashboardTile(
              title: 'My Appointments',
              icon: Icons.calendar_today,
              color: Colors.blue.shade400,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AppointmentsPage()),

              ),
            ),
            DashboardTile(
              title: 'Manage Appointments',
              icon: Icons.edit_calendar,
              color: Colors.green.shade400,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ManageAppointmentPage()),
              ),
            ),
            DashboardTile(
              title: 'Medical Records',
              icon: Icons.medical_services,
              color: Colors.orange.shade400,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) =>  MedicalRecordsPage()),
              ),
            ),
            DashboardTile(
              title: 'Patient Records',
              icon: Icons.folder_shared,
              color: Colors.purple.shade400,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) =>  PatientRecordsPage()),
              ),
            ),
            DashboardTile(
              title: 'Write Prescription',
              icon: Icons.note_add,
              color: Colors.teal.shade400,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) =>  WritePrescriptionPage()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable DashboardTile (same as PatientDashboard)
class DashboardTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const DashboardTile({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 4,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.white),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
