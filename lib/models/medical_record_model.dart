class MedicalRecord {
  final int? id;
  final int patientId;
  final String description;
  final String date;

  MedicalRecord({
    this.id,
    required this.patientId,
    required this.description,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patientId': patientId,
      'description': description,
      'date': date,
    };
  }

  factory MedicalRecord.fromMap(Map<String, dynamic> map) {
    return MedicalRecord(
      id: map['id'],
      patientId: map['patientId'],
      description: map['description'],
      date: map['date'],
    );
  }
}
