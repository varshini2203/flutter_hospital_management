// lib/features/auth/role_selection_page.dart
import 'package:flutter/material.dart';
import '../doctor/doctor_dashboard.dart';
import '../patient/patient_dashboard.dart';
import '../admin/admin_dashboard.dart';
import 'login_page.dart'; // make sure this exists

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hospital Data Management'),
        backgroundColor: Colors.lightBlueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              // Navigate back to Login Page
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: WrapAlignment.center,
          children: [
            RoleCard(
              title: 'Doctor',
              color: Colors.blue.shade400,
              icon: Icons.medical_services,
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const DoctorDashboard()),
                );
              },
            ),
            RoleCard(
              title: 'Patient',
              color: Colors.green.shade400,
              icon: Icons.person,
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const PatientDashboard()),
                );
              },
            ),
            RoleCard(
              title: 'Admin',
              color: Colors.orange.shade400,
              icon: Icons.admin_panel_settings,
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminDashboard()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Role Card with hover effect
class RoleCard extends StatefulWidget {
  final String title;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  const RoleCard({
    super.key,
    required this.title,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  @override
  State<RoleCard> createState() => _RoleCardState();
}

class _RoleCardState extends State<RoleCard> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    final cardWidth = 200.0;
    final cardHeight = 200.0;

    return MouseRegion(
      onEnter: (_) => setState(() => isHover = true),
      onExit: (_) => setState(() => isHover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: cardWidth,
          height: cardHeight,
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(20),
            boxShadow: isHover
                ? [
              BoxShadow(
                color: widget.color.withOpacity(0.6),
                blurRadius: 20,
                offset: const Offset(0, 10),
              )
            ]
                : [
              const BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 5),
              )
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, size: 60, color: Colors.white),
              const SizedBox(height: 20),
              Text(
                widget.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
