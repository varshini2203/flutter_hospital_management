class Doctor {
  int? id;
  String name;
  String specialization;

  Doctor({this.id, required this.name, required this.specialization});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'specialization': specialization,
    };
  }

  static Doctor fromMap(Map<String, dynamic> map) {
    return Doctor(
      id: map['id'],
      name: map['name'],
      specialization: map['specialization'],
    );
  }
}
