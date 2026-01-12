class User {
  String id;
  String name;
  String email;
  String role; // admin, doctor, patient

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  // Convert User to Map (for Firebase)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
    };
  }

  // Create User from Map
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      role: map['role'] ?? '',
    );
  }
}
