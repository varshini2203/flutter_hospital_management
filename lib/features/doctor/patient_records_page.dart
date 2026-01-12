import 'package:flutter/material.dart';

class PatientRecordsPage extends StatefulWidget {
  const PatientRecordsPage({super.key});

  @override
  State<PatientRecordsPage> createState() => _PatientRecordsPageState();
}

class _PatientRecordsPageState extends State<PatientRecordsPage> {
  final List<Map<String, String>> _records = [];

  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _diagnosisController = TextEditingController();

  InputDecoration _input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  void _addOrEditRecord({int? index}) {
    if (index != null) {
      _nameController.text = _records[index]['name']!;
      _ageController.text = _records[index]['age']!;
      _diagnosisController.text = _records[index]['diagnosis']!;
    } else {
      _nameController.clear();
      _ageController.clear();
      _diagnosisController.clear();
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(index == null ? 'Add Patient Record' : 'Edit Patient Record'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _nameController,
                decoration: _input('Patient Name', Icons.person),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                decoration: _input('Age', Icons.cake),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _diagnosisController,
                decoration: _input('Diagnosis', Icons.medical_information),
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
            onPressed: () {
              if (_nameController.text.isEmpty ||
                  _ageController.text.isEmpty ||
                  _diagnosisController.text.isEmpty) {
                return;
              }

              setState(() {
                if (index == null) {
                  _records.add({
                    'name': _nameController.text,
                    'age': _ageController.text,
                    'diagnosis': _diagnosisController.text,
                  });
                } else {
                  _records[index] = {
                    'name': _nameController.text,
                    'age': _ageController.text,
                    'diagnosis': _diagnosisController.text,
                  };
                }
              });

              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _deleteRecord(int index) {
    setState(() {
      _records.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Patient Records'),
        centerTitle: true,
      ),
      body: _records.isEmpty
          ? const Center(
        child: Text(
          'No patient records found',
          style: TextStyle(fontSize: 16),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _records.length,
        itemBuilder: (context, index) {
          final record = _records[index];
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.person),
              ),
              title: Text(
                record['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Age: ${record['age']} • Diagnosis: ${record['diagnosis']}',
              ),
              trailing: Wrap(
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _addOrEditRecord(index: index),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteRecord(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addOrEditRecord(),
        icon: const Icon(Icons.add),
        label: const Text('Add Record'),
      ),
    );
  }
}
