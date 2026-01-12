import 'package:flutter/material.dart';

class WritePrescriptionPage extends StatefulWidget {
  const WritePrescriptionPage({super.key});

  @override
  State<WritePrescriptionPage> createState() => _WritePrescriptionPageState();
}

class _WritePrescriptionPageState extends State<WritePrescriptionPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _patientNameController = TextEditingController();
  final TextEditingController _medicineController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  InputDecoration _input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  void _savePrescription() {
    if (_formKey.currentState!.validate()) {
      final prescription = {
        'patientName': _patientNameController.text,
        'medicine': _medicineController.text,
        'notes': _notesController.text,
      };

      // Save to DB / API later
      debugPrint('Prescription Saved: $prescription');

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Prescription saved successfully')),
      );

      _patientNameController.clear();
      _medicineController.clear();
      _notesController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Write Prescription'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: ListView(
                shrinkWrap: true,
                children: [
                  Text(
                    'Prescription Details',
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  /// Patient Name
                  TextFormField(
                    controller: _patientNameController,
                    decoration: _input('Patient Name', Icons.person),
                    validator: (value) =>
                    value == null || value.isEmpty
                        ? 'Enter patient name'
                        : null,
                  ),

                  const SizedBox(height: 16),

                  /// Medicine
                  TextFormField(
                    controller: _medicineController,
                    decoration: _input('Medicine Details', Icons.medication),
                    validator: (value) =>
                    value == null || value.isEmpty
                        ? 'Enter medicine details'
                        : null,
                  ),

                  const SizedBox(height: 16),

                  /// Notes
                  TextFormField(
                    controller: _notesController,
                    decoration: _input('Notes / Instructions', Icons.note),
                    maxLines: 4,
                  ),

                  const SizedBox(height: 24),

                  /// Save Button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: _savePrescription,
                      icon: const Icon(Icons.save),
                      label: const Text(
                        'Save Prescription',
                        style: TextStyle(fontSize: 16),
                      ),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
