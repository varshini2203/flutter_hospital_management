import 'package:flutter/material.dart';
import '../../database/local/patient_repository.dart';

class ManagePatientsPage extends StatefulWidget {
  const ManagePatientsPage({super.key});

  @override
  State<ManagePatientsPage> createState() => _ManagePatientsPageState();
}

class _ManagePatientsPageState extends State<ManagePatientsPage> {
  List<Map<String, dynamic>> patients = [];
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  String gender = 'Male';
  int? editingId;

  @override
  void initState() {
    super.initState();
    fetchPatients();
  }

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    super.dispose();
  }

  Future<void> fetchPatients() async {
    final data = await PatientRepository.getAll();
    setState(() => patients = data);
  }

  void clearForm() {
    nameController.clear();
    ageController.clear();
    gender = 'Male';
    editingId = null;
  }

  Future<void> savePatient() async {
    if (!_formKey.currentState!.validate()) return;

    final patientData = {
      'name': nameController.text,
      'age': int.parse(ageController.text),
      'gender': gender,
    };

    if (editingId == null) {
      await PatientRepository.insert(patientData);
    } else {
      await PatientRepository.update(editingId!, patientData);
    }

    clearForm();
    fetchPatients();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          editingId == null ? 'Patient added successfully' : 'Patient updated successfully',
        ),
      ),
    );
  }

  void editPatient(Map<String, dynamic> patient) {
    setState(() {
      editingId = patient['id'];
      nameController.text = patient['name'];
      ageController.text = patient['age'].toString();
      gender = patient['gender'];
    });
  }

  Future<void> deletePatient(int id) async {
    await PatientRepository.delete(id);
    fetchPatients();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Patients'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4A90E2), Color(0xFF50E3C2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [

            /// -------- FORM CARD --------
            Card(
              elevation: 8,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Patient Information',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4A90E2),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(
                          labelText: 'Patient Name',
                          prefixIcon: const Icon(Icons.person),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        validator: (v) => v == null || v.isEmpty ? 'Enter patient name' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: ageController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Age',
                          prefixIcon: const Icon(Icons.cake),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        validator: (v) => v == null || v.isEmpty ? 'Enter age' : null,
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        value: gender,
                        decoration: InputDecoration(
                          labelText: 'Gender',
                          prefixIcon: const Icon(Icons.people),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'Male', child: Text('Male')),
                          DropdownMenuItem(value: 'Female', child: Text('Female')),
                        ],
                        onChanged: (value) {
                          if (value != null) setState(() => gender = value);
                        },
                      ),
                      const SizedBox(height: 24),

                      /// -------- GRADIENT BUTTON --------
                      SizedBox(
                        height: 52,
                        child: ElevatedButton(
                          onPressed: savePatient,
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Ink(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF4A90E2), Color(0xFF50E3C2)],
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Center(
                              child: Text(
                                editingId == null ? 'Add Patient' : 'Update Patient',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// -------- LIST TITLE --------
            const Text(
              'Patients List',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A90E2),
              ),
            ),

            const SizedBox(height: 10),

            /// -------- PATIENT LIST --------
            patients.isEmpty
                ? const Center(child: Text('No patients yet', style: TextStyle(fontSize: 16)))
                : ListView.builder(
              physics: const NeverScrollableScrollPhysics(), // important!
              shrinkWrap: true, // important!
              itemCount: patients.length,
              itemBuilder: (_, index) {
                final patient = patients[index];
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFF4A90E2),
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    title: Text(
                      patient['name'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      'Age: ${patient['age']} • Gender: ${patient['gender']}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => editPatient(patient),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deletePatient(patient['id']),
                        ),
                      ],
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
