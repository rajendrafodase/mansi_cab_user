class ActivityEnrollmentModel {
  final int studentId;
  final String firstName;
  final String lastName;
  final String email;
  final String profileImageUrl;
  final String enrolledAt;

  ActivityEnrollmentModel({
    required this.studentId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.profileImageUrl,
    required this.enrolledAt,
  });

  String get fullName {
    return '$firstName $lastName'.trim();
  }

  factory ActivityEnrollmentModel.fromJson(Map<String, dynamic> json) {
    return ActivityEnrollmentModel(
      studentId: int.tryParse(json['student_id']?.toString() ?? '') ?? 0,
      firstName: json['first_name']?.toString() ?? '',
      lastName: json['last_name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      profileImageUrl: json['profile_image_url']?.toString() ?? '',
      enrolledAt: json['enrolled_at']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'student_id': studentId,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'profile_image_url': profileImageUrl,
      'enrolled_at': enrolledAt,
    };
  }
}