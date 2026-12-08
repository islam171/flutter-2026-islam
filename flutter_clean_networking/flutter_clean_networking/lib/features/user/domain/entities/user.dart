import 'package:equatable/equatable.dart';

/// Pure business object. No JSON, no Flutter, no HTTP.
class User extends Equatable {
  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
  });

  final int id;
  final String name;
  final String email;
  final String phone;

  @override
  List<Object?> get props => [id, name, email, phone];
}
