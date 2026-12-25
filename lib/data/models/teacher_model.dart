class TeacherListModel {
  final int id;
  final String email;
  final String phone;
  final String firstName;
  final String lastName;
  final String role;
  final String status;
  final String? suspensionReason;
  final int isVerified;
  final String? lastLogin;
  final String? createdAt;
  final String? updatedAt;
  final String? bio;
  final String? academicLevel;
  final String? professionalBio;
  final List<String> expertiseChips;
  final String? qualifications;
  final dynamic hourlyFee;
  final List<String> studyInterests;
  final String? profileImageUrl;
  final String? profileUpdatedAt;
  final ProfileStats? stats;

  TeacherListModel({
    required this.id,
    required this.email,
    required this.phone,
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.status,
    this.suspensionReason,
    required this.isVerified,
    this.lastLogin,
    this.createdAt,
    this.updatedAt,
    this.bio,
    this.academicLevel,
    this.professionalBio,
    required this.expertiseChips,
    this.qualifications,
    this.hourlyFee,
    required this.studyInterests,
    this.profileImageUrl,
    this.profileUpdatedAt,
    this.stats,
  });

  factory TeacherListModel.fromJson(Map<String, dynamic> json) {
    return TeacherListModel(
      id: json['id'] ?? 0,
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      firstName: json['first_name']?.toString() ?? '',
      lastName: json['last_name']?.toString() ?? '',
      role: json['role']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      suspensionReason: json['suspension_reason']?.toString(),
      isVerified: json['is_verified'] ?? 0,
      lastLogin: json['last_login']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
      bio: json['bio']?.toString(),
      academicLevel: json['academic_level']?.toString(),
      professionalBio: json['professional_bio']?.toString(),
      expertiseChips: (json['expertise_chips'] as List?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      qualifications: json['qualifications']?.toString(),
      hourlyFee: json['hourly_fee']?? '0',
      studyInterests: (json['study_interests'] as List?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      profileImageUrl: json['profile_image_url']?.toString(),
      profileUpdatedAt: json['profile_updated_at']?.toString(),
      stats: json['stats'] != null
          ? ProfileStats.fromJson(json['stats'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'phone': phone,
      'first_name': firstName,
      'last_name': lastName,
      'role': role,
      'status': status,
      'suspension_reason': suspensionReason,
      'is_verified': isVerified,
      'last_login': lastLogin,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'bio': bio,
      'academic_level': academicLevel,
      'professional_bio': professionalBio,
      'expertise_chips': expertiseChips,
      'qualifications': qualifications,
      'hourly_fee': hourlyFee,
      'study_interests': studyInterests,
      'profile_image_url': profileImageUrl,
      'profile_updated_at': profileUpdatedAt,
      'stats': stats,
    };
  }

  String get fullName => "$firstName $lastName".trim();

  String get initials {
    final f = firstName.isNotEmpty ? firstName[0] : "";
    final l = lastName.isNotEmpty ? lastName[0] : "";
    return (f + l).toUpperCase();
  }
}

class ProfileStats {
  final int questionsAnswered;
  final int resourcesAdded;
  final int sessionsDone;
  final int activitiesCreated;

  ProfileStats({
    required this.questionsAnswered,
    required this.resourcesAdded,
    required this.sessionsDone,
    required this.activitiesCreated,
  });

  factory ProfileStats.fromJson(Map<String, dynamic> json) {
    return ProfileStats(
      questionsAnswered: json['questions_answered'] ?? 0,
      resourcesAdded: json['resources_added'] ?? 0,
      sessionsDone: json['sessions_done'] ?? 0,
      activitiesCreated: json['activities_created'] ?? 0,
    );
  }
}