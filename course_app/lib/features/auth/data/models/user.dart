import 'dart:ffi';

class User {
  const User({
    required this.id,
    required this.username,
    required this.email,
    required this.password,
    required this.imageUrl
  });

  final int id;
  final String username;
  final String password;
  final String email;
  final String imageUrl;

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      username: json['username'],
      id: int.parse(json['id']),
      email: json['email'],
      password: json['password'],
      imageUrl: json['imageUrl']
    );
  }
}
