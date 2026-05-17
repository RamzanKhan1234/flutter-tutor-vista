class LoginModel {
  final int id;
  final String email;
  final String name;
  final String userType; // 👈 IMPORTANT (teacher / student)

  LoginModel({
    required this.id,
    required this.email,
    required this.name,
    required this.userType,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      userType: json['usertype'] ?? 'student', // 👈 backend se aana chahiye
    );
  }
}
