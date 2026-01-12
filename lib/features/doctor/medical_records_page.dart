import 'package:flutter/material.dart';
import '../../database/local/db_helper.dart';
import '../../models/medical_record_model.dart';

class MedicalRecordsPage extends StatefulWidget {
  const MedicalRecordsPage({super.key});

  @override
  State<MedicalRecordsPage> createState() => _MedicalRecordsPageState();
}

class _MedicalRecordsPageState extends State<MedicalRecordsPage> {
  List<MedicalRecord> records = [];

  final patientIdCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final dateCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchRecords();
  }

  Future<void> fetchRecords() async {
    final data = await DBHelper.getRecords();
    setState(() => records = data);
  }

  void clearFields() {
    patientIdCtrl.clear();
    descCtrl.clear();
    dateCtrl.clear();
  }

  InputDecoration _input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  Future<void> addRecord() async {
    if (patientIdCtrl.text.isEmpty ||
        descCtrl.text.isEmpty ||
        dateCtrl.text.isEmpty) return;

    await DBHelper.insertRecord(
      MedicalRecord(
        patientId: int.parse(patientIdCtrl.text),
        description: descCtrl.text,
        date: dateCtrl.text,
      ),
    );

    clearFields();
    fetchRecords();
  }

  Future<void> deleteRecord(int id) async {
    await DBHelper.deleteRecord(id);
    fetchRecords();
  }

  void editRecord(MedicalRecord record) {
    patientIdCtrl.text = record.patientId.toString();
    descCtrl.text = record.description;
    dateCtrl.text = record.date;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Update Medical Record'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: patientIdCtrl,
              decoration: _input('Patient ID', Icons.person),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descCtrl,
              decoration: _input('Description', Icons.description),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: dateCtrl,
              decoration: _input('Date', Icons.calendar_today),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              clearFields();
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await DBHelper.updateRecord(
                MedicalRecord(
                  id: record.id,
                  patientId: int.parse(patientIdCtrl.text),
                  description: descCtrl.text,
                  date: dateCtrl.text,
                ),
              );
              clearFields();
              Navigator.pop(context);
              fetchRecords();
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Medical Records')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// ADD FORM
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text('Add Medical Record',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    TextField(
                      controller: patientIdCtrl,
                      decoration: _input('Patient ID', Icons.person),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: descCtrl,
                      decoration: _input('Description', Icons.description),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: dateCtrl,
                      decoration: _input('Date', Icons.calendar_today),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: addRecord,
                        child: const Text('Add Record'),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// RECORD LIST
            records.isEmpty
                ? const Text('No medical records')
                : ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: records.length,
              itemBuilder: (_, i) {
                final r = records[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading:
                    const CircleAvatar(child: Icon(Icons.folder)),
                    title: Text(
                      'Patient ID: ${r.patientId}',
                      style:
                      const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle:
                    Text('${r.description}\n${r.date}'),
                    isThreeLine: true,
                    onTap: () => editRecord(r),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => deleteRecord(r.id!),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
