class Instructor {
  const Instructor({
    required this.name,
    required this.email,
    this.websiteUrl,
  });

  final String name;
  final String email;
  final String? websiteUrl;

  Instructor copyWith({
    String? name,
    String? email,
    String? websiteUrl,
  }) {
    return Instructor(
      name: name ?? this.name,
      email: email ?? this.email,
      websiteUrl: websiteUrl ?? this.websiteUrl,
    );
  }
}
