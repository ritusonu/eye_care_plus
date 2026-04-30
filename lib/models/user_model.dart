class UserModel {
  final String name;
  final String email;
  final String password;
  final String role; // patient or doctor

  UserModel({
    required this.name,
    required this.email,
    required this.password,
    required this.role,
  });
}
