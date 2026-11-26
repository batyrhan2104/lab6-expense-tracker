class UserProfile {
  final String fullName;
  final String email;
  final String role;

  UserProfile({
    required this.fullName,
    required this.email,
    this.role = 'Студент',
  });
}