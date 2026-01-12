import 'package:flutter/material.dart';
import '../../database/local/patient_repository.dart';

class PatientsPage extends StatefulWidget {
  const PatientsPage({super.key});

  @override
  State<PatientsPage> createState() => _PatientsPageState();
}

class _PatientsPageState extends State<PatientsPage> {
  List<Map<String, dynamic>> patients = [];
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  int? editingId;

  @override
  void initState() {
    super.initState();
    loadPatients();
  }

  Future<void> loadPatients() async {
    final list = await PatientRepository.getAll();
    setState(() => patients = list);
  }

  void resetForm() {
    nameController.clear();
    ageController.clear();
    genderController.clear();
    editingId = null;
  }

  Future<void> savePatient() async {
    if (nameController.text.isEmpty || ageController.text.isEmpty || genderController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    final data = {
      'name': nameController.text,
      'age': ageController.text,
      'gender': genderController.text,
    };

    if (editingId == null) {
      await PatientRepository.insert(data);
    } else {
      await PatientRepository.update(editingId!, data);
    }

    await loadPatients();
    resetForm();
  }

  Future<void> editPatient(Map<String, dynamic> patient) async {
    setState(() {
      nameController.text = patient['name'];
      ageController.text = patient['age'];
      genderController.text = patient['gender'];
      editingId = patient['id'] as int;
    });
  }

  Future<void> deletePatient(int id) async {
    await PatientRepository.delete(id);
    await loadPatients();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Patients')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: 'Name'),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: ageController,
                      decoration: const InputDecoration(labelText: 'Age'),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: genderController,
                      decoration: const InputDecoration(labelText: 'Gender'),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: savePatient,
                      child: Text(editingId == null ? 'Add Patient' : 'Update Patient'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: patients.length,
                itemBuilder: (context, index) {
                  final pat = patients[index];
                  return Card(
                    child: ListTile(
                      title: Text(pat['name']),
                      subtitle: Text('${pat['age']} / ${pat['gender']}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => editPatient(pat),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => deletePatient(pat['id'] as int),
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
