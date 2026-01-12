// lib/features/admin/admin_dashboard.dart
import 'package:flutter/material.dart';
import '../auth/role_selection_page.dart';
import 'manage_doctors_page.dart';
import 'manage_patients_page.dart';
import 'reports_page.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: Colors.lightBlueAccent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Go back to role selection page and remove current page from stack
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
              title: 'Manage Doctors',
              icon: Icons.medical_services,
              color: Colors.blue.shade400,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ManageDoctorsPage()),
              ),
            ),
            DashboardTile(
              title: 'Manage Patients',
              icon: Icons.person,
              color: Colors.green.shade400,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ManagePatientsPage()),
              ),
            ),
            DashboardTile(
              title: 'Reports',
              icon: Icons.bar_chart,
              color: Colors.orange.shade400,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ReportsPage()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable Dashboard Tile for Admin, Patient, Doctor dashboards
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
