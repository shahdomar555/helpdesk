enum UserRole {
  employee,
  admin;

  String get name => this == UserRole.employee ? 'employee' : 'admin';

  static UserRole fromString(String val) {
    return val.toLowerCase() == 'admin' ? UserRole.admin : UserRole.employee;
  }
}

class AppUser {
  final String id;
  final String username;
  final String email;
  final UserRole role;

  AppUser({
    required this.id,
    required this.username,
    required this.email,
    required this.role,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      role: UserRole.fromString(json['role'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'role': role.name,
    };
  }
}
