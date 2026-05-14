import 'dart:collection';

class User {
  final String email;
  final String password;

  User({required this.email, required this.password});

  static HashSet<User> users = HashSet<User>();

  @override
  bool operator ==(Object other) {
    return other is User && other.email == email;
  }

  @override
  int get hashCode => email.hashCode;
}