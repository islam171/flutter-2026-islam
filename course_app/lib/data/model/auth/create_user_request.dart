class CreateUserRequest {
  final String email;
  final String password;

  final String fullName;

  CreateUserRequest({
    required this.email,
    required this.fullName,
    required this.password,
  });
}
