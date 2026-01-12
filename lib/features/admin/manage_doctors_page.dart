import 'package:flutter/material.dart';
import '../../database/local/doctor_repository.dart';

class ManageDoctorsPage extends StatefulWidget {
  const ManageDoctorsPage({super.key});

  @override
  State<ManageDoctorsPage> createState() => _ManageDoctorsPageState();
}

class _ManageDoctorsPageState extends State<ManageDoctorsPage> {
  List<Map<String, dynamic>> doctors = [];
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final specializationController = TextEditingController();
  int? editingId;

  @override
  void initState() {
    super.initState();
    fetchDoctors();
  }

  @override
  void dispose() {
    nameController.dispose();
    specializationController.dispose();
    super.dispose();
  }

  Future<void> fetchDoctors() async {
    final data = await DoctorRepository.getAll();
    setState(() => doctors = data);
  }

  void clearForm() {
    nameController.clear();
    specializationController.clear();
    editingId = null;
  }

  Future<void> saveDoctor() async {
    if (!_formKey.currentState!.validate()) return;

    final doctorData = {
      'name': nameController.text,
      'specialization': specializationController.text,
    };

    if (editingId == null) {
      await DoctorRepository.insert(doctorData);
    } else {
      await DoctorRepository.update(editingId!, doctorData);
    }

    clearForm();
    fetchDoctors();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          editingId == null ? 'Doctor added successfully' : 'Doctor updated successfully',
        ),
      ),
    );
  }

  Future<void> deleteDoctor(int id) async {
    await DoctorRepository.delete(id);
    fetchDoctors();
  }

  void editDoctor(Map<String, dynamic> doctor) {
    setState(() {
      editingId = doctor['id'];
      nameController.text = doctor['name'];
      specializationController.text = doctor['specialization'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Doctors'),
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
                        'Doctor Information',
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
                          labelText: 'Doctor Name',
                          prefixIcon: const Icon(Icons.person),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        validator: (v) => v == null || v.isEmpty ? 'Enter doctor name' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: specializationController,
                        decoration: InputDecoration(
                          labelText: 'Specialization',
                          prefixIcon: const Icon(Icons.medical_services),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        validator: (v) => v == null || v.isEmpty ? 'Enter specialization' : null,
                      ),
                      const SizedBox(height: 24),

                      /// -------- GRADIENT BUTTON --------
                      SizedBox(
                        height: 52,
                        child: ElevatedButton(
                          onPressed: saveDoctor,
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
                                editingId == null ? 'Add Doctor' : 'Update Doctor',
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
              'Doctors List',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A90E2),
              ),
            ),

            const SizedBox(height: 10),

            /// -------- DOCTOR LIST --------
            doctors.isEmpty
                ? const Center(child: Text('No doctors yet', style: TextStyle(fontSize: 16)))
                : ListView.builder(
              physics: const NeverScrollableScrollPhysics(), // important!
              shrinkWrap: true, // important!
              itemCount: doctors.length,
              itemBuilder: (_, index) {
                final doctor = doctors[index];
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
                      doctor['name'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(doctor['specialization']),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => editDoctor(doctor),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteDoctor(doctor['id']),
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
