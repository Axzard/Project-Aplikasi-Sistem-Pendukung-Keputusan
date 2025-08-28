class User {
  final String namaLengkap;
  final String email;
  final String password;
  final String role;

  User({
    required this.namaLengkap,
    required this.email,
    required this.password,
    required this.role,
  });

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      namaLengkap: map['namaLengkap'] ?? '',
      email: map['email'] ?? '',
      password: map['password'] ?? '',
      role: map['role'] ?? 'siswaSMA',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'namaLengkap': namaLengkap,
      'email': email,
      'password': password,
      'role': role,
    };
  }

  String getNamaLengkap() => namaLengkap;
  String getEmail() => email;
  String getRole() => role;
}
