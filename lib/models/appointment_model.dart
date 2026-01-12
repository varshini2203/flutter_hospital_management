class Appointment {
  final int? id;
  final String patientName;
  final String doctorName;
  final String date;
  final String time;
  final String notes;

  Appointment({
    this.id,
    required this.patientName,
    required this.doctorName,
    required this.date,
    required this.time,
    required this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patient_name': patientName,
      'doctor_name': doctorName,
      'date': date,
      'time': time,
      'notes': notes,
    };
  }

  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      id: map['id'],
      patientName: map['patient_name'],
      doctorName: map['doctor_name'],
      date: map['date'],
      time: map['time'],
      notes: map['notes'] ?? '',
    );
  }
}
