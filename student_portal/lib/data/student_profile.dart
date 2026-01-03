class StudentProfile {
  final String name;
  final String group;
  final String specialty;
  final String email;
  final String studentId;
  final String description;
  final String photoUrl;

  StudentProfile({
    required this.name,
    required this.group,
    required this.specialty,
    required this.email,
    required this.studentId,
    required this.description,
    required this.photoUrl,
  });
  factory StudentProfile.fromJson(Map<String, dynamic> json) {
    return StudentProfile(
      name: json['name'] ?? 'Без імені',
      group: json['group'] ?? '-',
      specialty: json['specialty'] ?? '-',
      email: json['email'] ?? '-',
      studentId: json['studentId'] ?? '-',
      description: json['description'] ?? '',
      photoUrl: json['photoUrl'] ?? 'assets/photo.jpg',
    );
  }
}
