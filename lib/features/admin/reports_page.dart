import 'package:flutter/material.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports'),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Top Summary Cards
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _ReportCard(
                  title: 'Appointments',
                  value: '120',
                  icon: Icons.event_note,
                  color: Colors.blue,
                ),
                _ReportCard(
                  title: 'Patients',
                  value: '80',
                  icon: Icons.person,
                  color: Colors.orange,
                ),
                _ReportCard(
                  title: 'Doctors',
                  value: '15',
                  icon: Icons.medical_services,
                  color: Colors.green,
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Example Report List
            Expanded(
              child: ListView(
                children: [
                  _ReportListItem(
                    title: 'Monthly Appointments',
                    subtitle: 'January 2026',
                    icon: Icons.calendar_today,
                    color: Colors.blue.shade200,
                  ),
                  _ReportListItem(
                    title: 'Top Doctor',
                    subtitle: 'Dr. John Doe',
                    icon: Icons.star,
                    color: Colors.orange.shade200,
                  ),
                  _ReportListItem(
                    title: 'Most Active Patient',
                    subtitle: 'Patient ID: 102',
                    icon: Icons.person,
                    color: Colors.green.shade200,
                  ),
                  _ReportListItem(
                    title: 'Pending Reports',
                    subtitle: '5 reports pending',
                    icon: Icons.pending_actions,
                    color: Colors.red.shade200,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Report Card Widget
class _ReportCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _ReportCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        color: color,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          child: Column(
            children: [
              Icon(icon, size: 40, color: Colors.white),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Report List Item Widget
class _ReportListItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _ReportListItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // Action on tap if needed
        },
      ),
    );
  }
}
